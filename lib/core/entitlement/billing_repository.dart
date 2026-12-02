import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart'
    show ReplacementMode;
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'entitlement_service.dart';

/// Google Play product IDs (create them in Play Console with these IDs):
/// a subscription with base plans `monthly` and `yearly`, and a one-time
/// (non-consumable) lifetime product.
abstract final class BillingProducts {
  static const subscription = 'premium';
  static const lifetime = 'premium_lifetime';
  static const all = {subscription, lifetime};

  /// True when purchases go through the App Store (iOS), not Google Play.
  static bool get appleStore => defaultTargetPlatform == TargetPlatform.iOS;

  /// Where the user manages or cancels the subscription for this store.
  static String get manageSubscriptionUrl => appleStore
      ? 'https://apps.apple.com/account/subscriptions'
      : 'https://play.google.com/store/account/subscriptions'
            '?sku=$subscription&package=com.YeS.OzelEgitimOyunlari';

  /// Opens the store's subscription management. On iOS this is Apple's
  /// sheet inside the app (it also lists TestFlight purchases, which the
  /// web page does not); the web page is the fallback.
  static Future<void> openManageSubscriptions() async {
    if (appleStore) {
      try {
        await InAppPurchase.instance
            .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>()
            .showManageSubscriptions();
        return;
      } catch (_) {
        // Falls through to the web page.
      }
    }
    await launchUrl(
      Uri.parse(manageSubscriptionUrl),
      mode: LaunchMode.externalApplication,
    );
  }

  /// App Store has no base plans: the two subscriptions are separate
  /// products in one subscription group (create them in App Store Connect
  /// with these IDs); the lifetime product keeps its Play ID.
  static const appleMonthly = 'premium_monthly';
  static const appleYearly = 'premium_yearly';
  static const apple = {appleMonthly, appleYearly, lifetime};

  /// The plan (monthly, yearly, lifetime) an App Store product ID stands for.
  static String? applePlan(String productId) => switch (productId) {
    appleMonthly => 'monthly',
    appleYearly => 'yearly',
    lifetime => 'lifetime',
    _ => null,
  };
}

/// Which Play offer of a plan a purchase uses (Android).
enum BillingOffer { base, trial, discount }

/// Debug/profile QA only: `--dart-define=QA_PLAY_OFFERS=true` shows the
/// 7-day Play trial and the yearly discount as if Play had returned them
/// (with made-up plans when the store has none). Release builds ignore it.
const qaPlayOffers = !kReleaseMode && bool.fromEnvironment('QA_PLAY_OFFERS');

class BillingPlan {
  final ProductDetails product;
  final String id, recurringPrice, period;
  final String? offerToken;
  final bool sevenDayTrial;

  /// Price in micros of the store currency (for the yearly saving badge).
  final int priceMicros;

  /// Yearly only: Play's 7-day free trial offer (`trial-7d`); Play returns
  /// it only to a user who never had this subscription.
  final String? trialOfferToken;

  /// Yearly only: the first-year discount offer (`yearly-indirim`), with
  /// its first-year price text and micros.
  final String? discountOfferToken;
  final String? discountPrice;
  final int discountPriceMicros;
  bool get lifetime => id == 'lifetime';
  bool get playTrial => trialOfferToken != null;
  bool get hasDiscount => discountOfferToken != null && discountPrice != null;

  /// Whole-percent discount of the first year (e.g. 40).
  int? get discountPercent {
    if (!hasDiscount || priceMicros <= 0 || discountPriceMicros <= 0) {
      return null;
    }
    return ((1 - discountPriceMicros / priceMicros) * 100).round();
  }

  const BillingPlan(
    this.product,
    this.id,
    this.recurringPrice,
    this.period,
    this.offerToken,
    this.sevenDayTrial, {
    this.priceMicros = 0,
    this.trialOfferToken,
    this.discountOfferToken,
    this.discountPrice,
    this.discountPriceMicros = 0,
  });

  BillingPlan withOffers({
    String? trialOfferToken,
    String? discountOfferToken,
    String? discountPrice,
    int? discountPriceMicros,
  }) => BillingPlan(
    product,
    id,
    recurringPrice,
    period,
    offerToken,
    sevenDayTrial,
    priceMicros: priceMicros,
    trialOfferToken: trialOfferToken ?? this.trialOfferToken,
    discountOfferToken: discountOfferToken ?? this.discountOfferToken,
    discountPrice: discountPrice ?? this.discountPrice,
    discountPriceMicros: discountPriceMicros ?? this.discountPriceMicros,
  );

  /// The token a purchase of [offer] sends to Play.
  String? tokenFor(BillingOffer offer) => switch (offer) {
    BillingOffer.base => offerToken,
    BillingOffer.trial => trialOfferToken,
    BillingOffer.discount => discountOfferToken,
  };

  /// Whole-percent saving of a yearly price over twelve monthly payments.
  static int? yearlySaving(List<BillingPlan> plans) {
    final monthly = plans.where((p) => p.id == 'monthly').firstOrNull;
    final yearly = plans.where((p) => p.id == 'yearly').firstOrNull;
    if (monthly == null || yearly == null || monthly.priceMicros <= 0) {
      return null;
    }
    final saving = 1 - yearly.priceMicros / (monthly.priceMicros * 12);
    final percent = (saving * 100).round();
    return percent >= 5 ? percent : null;
  }
}

class BillingRepository extends ChangeNotifier {
  final EntitlementService entitlement;
  final InAppPurchase store;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  List<BillingPlan> plans = [];
  bool available = false, loading = false, pending = false;

  /// Play itself said the payment is pending (e.g. a slow payment method);
  /// only then does "waiting" outlive the purchase sheet.
  bool _storeReportedPending = false;
  Timer? _settle;

  /// Back in the app after the purchase sheet: if Play has sent nothing
  /// within a few seconds, the sheet was closed, so the buttons come back.
  void appResumed() {
    // Android: a purchase whose acknowledgement failed (offline) is refunded
    // by Play after 3 days; asking Play again acknowledges it. At most every
    // 6 hours, and never while a purchase sheet is open.
    final last = _lastRestore;
    if (_android &&
        available &&
        (!pending || _storeReportedPending) &&
        (last == null ||
            DateTime.now().difference(last) > const Duration(hours: 6))) {
      unawaited(restore());
    }
    if (!pending || _storeReportedPending) return;
    _settle?.cancel();
    _settle = Timer(const Duration(seconds: 4), () {
      if (pending && !_storeReportedPending) {
        pending = false;
        notifyListeners();
      }
    });
  }

  String? error;

  /// A new purchase went through (not a restore); for the install funnel.
  /// [playTrial]: bought with Play's 7-day trial offer.
  final void Function(bool playTrial)? onPurchased;

  /// The store's purchase sheet opened (for the install funnel).
  final void Function()? onSheetOpened;

  /// A subscription this device had is no longer reported by the store
  /// (cancelled and run out, refunded or expired); for the install funnel.
  final void Function()? onSubscriptionEnded;

  /// Base plan of the purchase sheet that is open (monthly or yearly).
  String? _buyingPlan;

  /// The active subscription purchase Play reported (for a plan change).
  GooglePlayPurchaseDetails? ownedSubscription;

  BillingRepository(
    this.entitlement, {
    InAppPurchase? store,
    this.onPurchased,
    this.onSheetOpened,
    this.onSubscriptionEnded,
  }) : store = store ?? InAppPurchase.instance;

  /// Plans were asked for at least once (the app start does that).
  bool started = false;

  Future<void> initialize() async {
    if (loading) return;
    started = true;
    loading = true;
    error = null;
    notifyListeners();
    try {
      if (kIsWeb || !_android && !_apple) {
        available = false;
        return;
      }
      available = await store.isAvailable();
      if (!available) {
        if (qaPlayOffers && _android) plans = qaOfferPlans(plans);
        return;
      }
      _subscription ??= store.purchaseStream.listen(
        _purchases,
        onError: (_) {
          error = 'store_error';
          pending = false;
          notifyListeners();
        },
      );
      final response = await store.queryProductDetails(
        _apple ? BillingProducts.apple : BillingProducts.all,
      );
      if (response.error != null) {
        if (qaPlayOffers && _android) {
          plans = qaOfferPlans(plans);
        } else {
          error = 'store_error';
        }
        return;
      }
      plans = [];
      String? trialToken, discountToken, discountPrice;
      int? discountMicros;
      if (_apple) {
        for (final product in response.productDetails) {
          final id = BillingProducts.applePlan(product.id);
          if (id == null || plans.any((p) => p.id == id)) continue;
          plans.add(
            BillingPlan(
              product,
              id,
              product.price,
              switch (id) {
                'monthly' => 'P1M',
                'yearly' => 'P1Y',
                _ => '',
              },
              null,
              false,
              priceMicros: (product.rawPrice * 1000000).round(),
            ),
          );
        }
      }
      for (final product
          in _apple
              ? const <GooglePlayProductDetails>[]
              : response.productDetails.whereType<GooglePlayProductDetails>()) {
        if (product.id == BillingProducts.lifetime) {
          if (!plans.any((p) => p.lifetime)) {
            plans.add(
              BillingPlan(
                product,
                'lifetime',
                product.price,
                '',
                null,
                false,
                priceMicros: (product.rawPrice * 1000000).round(),
              ),
            );
          }
          continue;
        }
        final index = product.subscriptionIndex;
        final offers = product.productDetails.subscriptionOfferDetails;
        if (index == null || offers == null) continue;
        final offer = offers[index];
        if (!['monthly', 'yearly'].contains(offer.basePlanId) ||
            offer.pricingPhases.isEmpty) {
          continue;
        }
        final first = offer.pricingPhases.first;
        if (offer.offerId != null) {
          // Only the two yearly offers; any other offer id is ignored.
          if (offer.basePlanId != 'yearly') continue;
          if (offer.offerId == 'trial-7d' &&
              first.priceAmountMicros == 0 &&
              first.billingPeriod == 'P7D') {
            trialToken = offer.offerIdToken;
          } else if (offer.offerId == 'yearly-indirim' &&
              offer.pricingPhases.length > 1 &&
              first.priceAmountMicros > 0 &&
              first.billingPeriod == 'P1Y') {
            discountToken = offer.offerIdToken;
            discountPrice = first.formattedPrice;
            discountMicros = first.priceAmountMicros;
          }
          continue;
        }
        final recurring = offer.pricingPhases.last;
        final plan = BillingPlan(
          product,
          offer.basePlanId,
          recurring.formattedPrice,
          recurring.billingPeriod,
          offer.offerIdToken,
          false,
          priceMicros: recurring.priceAmountMicros,
        );
        if (!plans.any((p) => p.id == plan.id)) plans.add(plan);
      }
      final yearly = plans.indexWhere((p) => p.id == 'yearly');
      if (yearly >= 0) {
        plans[yearly] = plans[yearly].withOffers(
          trialOfferToken: trialToken,
          discountOfferToken: discountToken,
          discountPrice: discountPrice,
          discountPriceMicros: discountMicros,
        );
      }
      // Monthly, yearly, then the one-time purchase.
      const order = ['monthly', 'yearly', 'lifetime'];
      plans.sort((a, b) => order.indexOf(a.id).compareTo(order.indexOf(b.id)));
      if (qaPlayOffers && _android) plans = qaOfferPlans(plans);
      await restore();
    } catch (_) {
      error = 'store_error';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// QA_PLAY_OFFERS: the yearly plan gets a made-up trial and discount offer
  /// (on Play's real prices when they came in, else 59,99 / 499,99 TL).
  static List<BillingPlan> qaOfferPlans(List<BillingPlan> plans) {
    final product = ProductDetails(
      id: BillingProducts.subscription,
      title: 'Premium',
      description: 'Premium',
      price: '₺499,99',
      rawPrice: 499.99,
      currencyCode: 'TRY',
      currencySymbol: '₺',
    );
    final list = plans.where((p) => !p.lifetime).isNotEmpty
        ? [...plans]
        : [
            BillingPlan(
              product,
              'monthly',
              '₺59,99',
              'P1M',
              null,
              false,
              priceMicros: 59990000,
            ),
            BillingPlan(
              product,
              'yearly',
              '₺499,99',
              'P1Y',
              null,
              false,
              priceMicros: 499990000,
            ),
          ];
    final i = list.indexWhere((p) => p.id == 'yearly');
    if (i < 0) return list;
    final y = list[i];
    final micros = (y.priceMicros * 0.6 / 10000).round() * 10000;
    list[i] = y.withOffers(
      trialOfferToken: y.trialOfferToken ?? 'qa-trial',
      discountOfferToken: y.discountOfferToken ?? 'qa-discount',
      discountPrice:
          y.discountPrice ??
          NumberFormat.currency(
            locale: 'tr',
            symbol: '₺',
            decimalDigits: 2,
          ).format(micros / 1000000),
      discountPriceMicros: y.discountOfferToken != null
          ? y.discountPriceMicros
          : micros,
    );
    return list;
  }

  bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  bool get _apple => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  /// App Store purchases a restore reported (null while none is running).
  List<PurchaseDetails>? _appleRestored;

  /// App Store: the current entitlements arrive on the purchase stream as
  /// "restored" (StoreKit 2, no sign-in prompt) before the call returns.
  Future<void> _restoreApple() async {
    final restored = _appleRestored = [];
    try {
      await store.restorePurchases();
      // Let the stream deliver what the call sent before it returned.
      await Future<void>.delayed(const Duration(milliseconds: 300));
    } finally {
      _appleRestored = null;
    }
    final current = restored
        .where((p) => BillingProducts.apple.contains(p.productID))
        .toList();
    final plan = current
        .map((p) => BillingProducts.applePlan(p.productID))
        .where((id) => id == 'monthly' || id == 'yearly')
        .firstOrNull;
    if (plan != null && entitlement.subscriptionPlan != plan) {
      await entitlement.setSubscriptionPlan(plan);
    }
    final hadSubscription = entitlement.storeActive;
    await entitlement.confirmStoreState(
      plan != null,
      lifetime: current.any((p) => p.productID == BillingProducts.lifetime),
    );
    if (hadSubscription && plan == null) onSubscriptionEnded?.call();
    final times = [
      for (final p in current)
        if (int.tryParse(p.transactionDate ?? '') case final ms?)
          DateTime.fromMillisecondsSinceEpoch(ms),
    ]..sort();
    await entitlement.setPurchasedAt(times.lastOrNull);
    for (final p in current) {
      if (p.pendingCompletePurchase) await store.completePurchase(p);
    }
    notifyListeners();
  }

  DateTime? _lastRestore;

  Future<void> restore() async {
    if (!available) return;
    _lastRestore = DateTime.now();
    if (_apple) {
      try {
        await _restoreApple();
      } catch (_) {
        error = 'store_error';
        notifyListeners();
      }
      return;
    }
    try {
      final addition = store
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
      final result = await addition.queryPastPurchases();
      if (result.error != null) {
        error = 'store_error';
        notifyListeners();
        return;
      }
      final current = result.pastPurchases
          .where(
            (p) =>
                BillingProducts.all.contains(p.productID) &&
                (p.status == PurchaseStatus.purchased ||
                    p.status == PurchaseStatus.restored),
          )
          .toList();
      // A slow payment Play reported as pending that is no longer pending
      // (declined or expired): the buttons come back instead of "waiting".
      if (_storeReportedPending &&
          !result.pastPurchases.any(
            (p) =>
                BillingProducts.all.contains(p.productID) &&
                p.status == PurchaseStatus.pending,
          )) {
        _storeReportedPending = false;
        pending = false;
      }
      final hadSubscription = entitlement.storeActive;
      final subscribed = current.any(
        (p) => p.productID == BillingProducts.subscription,
      );
      await entitlement.confirmStoreState(
        subscribed,
        lifetime: current.any((p) => p.productID == BillingProducts.lifetime),
      );
      if (hadSubscription && !subscribed) onSubscriptionEnded?.call();
      // Purchase time Play reports for what is owned (milliseconds).
      final times = [
        for (final p in current)
          if (int.tryParse(p.transactionDate ?? '') case final ms?)
            DateTime.fromMillisecondsSinceEpoch(ms),
      ]..sort();
      await entitlement.setPurchasedAt(times.lastOrNull);
      ownedSubscription = current
          .whereType<GooglePlayPurchaseDetails>()
          .where((p) => p.productID == BillingProducts.subscription)
          .firstOrNull;
      for (final p in current) {
        if (p.pendingCompletePurchase) await store.completePurchase(p);
      }
      notifyListeners();
    } catch (_) {
      error = 'store_error';
      notifyListeners();
    }
  }

  /// Offer of the purchase sheet that is open.
  BillingOffer _buyingOffer = BillingOffer.base;

  Future<void> buy(
    BillingPlan plan, {
    BillingOffer offer = BillingOffer.base,
  }) async {
    if (!available || pending) return;
    pending = true;
    error = null;
    _buyingPlan = plan.id;
    _buyingOffer = plan.tokenFor(offer) == null ? BillingOffer.base : offer;
    notifyListeners();
    try {
      // Monthly <-> yearly is a plan change of the same subscription: to
      // yearly at once (full yearly price, unused monthly days credited by
      // Play), to monthly when the paid year ends.
      if (_apple) {
        // Monthly <-> yearly in one subscription group: the App Store
        // handles the change (and its timing) itself.
        final launched = await store.buyNonConsumable(
          purchaseParam: PurchaseParam(productDetails: plan.product),
        );
        if (!launched) pending = false;
        if (launched) onSheetOpened?.call();
        notifyListeners();
        return;
      }
      final owned = ownedSubscription;
      final change =
          owned != null &&
              !plan.lifetime &&
              entitlement.subscriptionPlan != plan.id
          ? ChangeSubscriptionParam(
              oldPurchaseDetails: owned,
              replacementMode: plan.id == 'yearly'
                  ? ReplacementMode.chargeFullPrice
                  : ReplacementMode.deferred,
            )
          : null;
      final launched = await store.buyNonConsumable(
        purchaseParam: GooglePlayPurchaseParam(
          productDetails: plan.product,
          offerToken: plan.tokenFor(_buyingOffer),
          changeSubscriptionParam: change,
        ),
      );
      if (!launched) pending = false;
      if (launched) onSheetOpened?.call();
    } catch (_) {
      error = 'purchase_error';
      pending = false;
    }
    notifyListeners();
  }

  Future<void> _purchases(List<PurchaseDetails> purchases) async {
    for (final p in purchases) {
      final restoring = _appleRestored;
      if (restoring != null && p.status == PurchaseStatus.restored) {
        restoring.add(p);
        continue;
      }
      if (!BillingProducts.all.contains(p.productID) &&
          !(_apple && BillingProducts.apple.contains(p.productID))) {
        continue;
      }
      if (p.status == PurchaseStatus.pending) {
        pending = true;
        _storeReportedPending = true;
        continue;
      }
      pending = false;
      _storeReportedPending = false;
      if (p.status == PurchaseStatus.purchased ||
          p.status == PurchaseStatus.restored) {
        if (p.status == PurchaseStatus.purchased) {
          final plan = _buyingPlan;
          final playTrial =
              p.productID == BillingProducts.subscription &&
              plan == 'yearly' &&
              _buyingOffer == BillingOffer.trial;
          if (p.productID == BillingProducts.subscription &&
              (plan == 'monthly' || plan == 'yearly')) {
            await entitlement.setSubscriptionPlan(plan!);
            // Bought with Play's 7-day trial: the trial reminders and the
            // admin's "trial" label count from now.
            if (_buyingOffer == BillingOffer.trial) {
              await entitlement.setPlayTrialStarted(entitlement.now());
            }
          }
          onPurchased?.call(playTrial);
        }
        if (_apple && p.status == PurchaseStatus.purchased) {
          // StoreKit verified this transaction: unlock at once. A restore
          // here runs inside this listener and can miss its own events, which
          // left the offer open (and Premium off) until the next app start.
          final id = BillingProducts.applePlan(p.productID);
          if ((id == 'monthly' || id == 'yearly') &&
              entitlement.subscriptionPlan != id) {
            await entitlement.setSubscriptionPlan(id!);
          }
          final lifetime = id == 'lifetime';
          await entitlement.confirmStoreState(
            !lifetime || entitlement.storeActive,
            lifetime: lifetime || entitlement.lifetimeOwned,
          );
          if (int.tryParse(p.transactionDate ?? '') case final ms?) {
            await entitlement.setPurchasedAt(
              DateTime.fromMillisecondsSinceEpoch(ms),
            );
          }
          if (p.pendingCompletePurchase) await store.completePurchase(p);
          continue;
        }
        // Refresh active ownership from Play before unlocking access.
        await restore();
        if (p.pendingCompletePurchase) await store.completePurchase(p);
      } else if (p.status == PurchaseStatus.error) {
        error = 'purchase_error';
      }
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _settle?.cancel();
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}
