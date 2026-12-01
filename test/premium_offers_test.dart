import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:special_education_games/core/entitlement/billing_repository.dart';
import 'package:special_education_games/core/entitlement/premium_offers.dart';

final _product = ProductDetails(
  id: 'premium',
  title: 'Premium',
  description: 'Premium',
  price: '₺499,99',
  rawPrice: 499.99,
  currencyCode: 'TRY',
  currencySymbol: '₺',
);

void main() {
  group('trial reminders', () {
    test('day 5 and day 6 of the trial at 18:30 local', () {
      final start = DateTime(2026, 12, 1, 9, 15);
      final times = PremiumOffers.reminderTimes(start, start);
      expect(times, [
        (0, DateTime(2026, 12, 6, 18, 30)),
        (1, DateTime(2026, 12, 7, 18, 30)),
      ]);
    });

    test('a reminder already past is dropped', () {
      final start = DateTime(2026, 12, 1, 9, 15);
      final times = PremiumOffers.reminderTimes(
        start,
        DateTime(2026, 12, 6, 19),
      );
      expect(times, [(1, DateTime(2026, 12, 7, 18, 30))]);
      expect(PremiumOffers.reminderTimes(start, DateTime(2026, 12, 8)), []);
    });

    test('month end rolls over', () {
      final times = PremiumOffers.reminderTimes(
        DateTime(2026, 12, 28, 22),
        DateTime(2026, 12, 28, 22),
      );
      expect(times.map((t) => t.$2), [
        DateTime(2027, 1, 2, 18, 30),
        DateTime(2027, 1, 3, 18, 30),
      ]);
    });

    test('running trial: Play week first, then the in-app trial', () {
      final now = DateTime(2026, 12, 5);
      final play = DateTime(2026, 12, 1);
      expect(PremiumOffers.runningTrialStart(now: now, playStart: play), play);
      expect(
        PremiumOffers.runningTrialStart(
          now: DateTime(2026, 12, 8, 1),
          playStart: play,
        ),
        isNull,
      );
      final inApp = DateTime(2026, 12, 2);
      expect(
        PremiumOffers.runningTrialStart(
          now: now,
          inAppStart: inApp,
          inAppEnd: inApp.add(const Duration(days: 7)),
        ),
        inApp,
      );
    });
  });

  group('trial reminders fire once', () {
    final start = DateTime(2026, 12, 1, 9);
    test('none under 10 minutes of play', () {
      expect(
        PremiumOffers.reminderPlan(start: start, now: start, minutesPlayed: 9),
        isEmpty,
      );
      expect(
        PremiumOffers.reminderPlan(start: start, now: start, minutesPlayed: 10),
        hasLength(2),
      );
    });

    test('a reminder whose time came is never planned again', () {
      final planned = {
        0: DateTime(2026, 12, 6, 18, 30),
        1: DateTime(2026, 12, 7, 18, 30),
      };
      final after = DateTime(2026, 12, 6, 18, 31);
      final fired = PremiumOffers.firedFrom(planned, after);
      expect(fired, {0});
      // Clock set back to before the first reminder: still not again.
      expect(
        PremiumOffers.reminderPlan(
          start: start,
          now: DateTime(2026, 12, 6, 12),
          minutesPlayed: 30,
          fired: fired,
        ).map((r) => r.$1),
        [1],
      );
      // Many reschedules (every open, every game) plan the same two times.
      final plans = [
        for (var i = 0; i < 50; i++)
          PremiumOffers.reminderPlan(
            start: start,
            now: start.add(Duration(minutes: i)),
            minutesPlayed: 30,
          ),
      ];
      expect(plans.map((p) => p.toString()).toSet().length, 1);
      expect(plans.first.map((r) => r.$2), planned.values);
    });
  });

  group('discount after the trial', () {
    final end = DateTime(2026, 12, 8);
    test('only once the trial is over and nothing was bought', () {
      expect(
        PremiumOffers.trialEndedUnpaid(
          now: end.subtract(const Duration(minutes: 1)),
          premium: false,
          inAppEnd: end,
        ),
        isFalse,
      );
      expect(
        PremiumOffers.trialEndedUnpaid(now: end, premium: false, inAppEnd: end),
        isTrue,
      );
      expect(
        PremiumOffers.trialEndedUnpaid(now: end, premium: true, inAppEnd: end),
        isFalse,
      );
      expect(
        PremiumOffers.trialEndedUnpaid(
          now: DateTime(2026, 12, 8),
          premium: false,
          playStart: DateTime(2026, 12, 1),
        ),
        isTrue,
      );
      expect(PremiumOffers.trialEndedUnpaid(now: end, premium: false), isFalse);
    });

    test('48 hours from the first showing, then never again', () {
      final shown = DateTime(2026, 12, 8, 10);
      expect(PremiumOffers.discountOpen(null, shown), isFalse);
      expect(PremiumOffers.discountOpen(shown, shown), isTrue);
      expect(PremiumOffers.hoursLeft(shown, shown), 48);
      expect(
        PremiumOffers.hoursLeft(
          shown,
          shown.add(const Duration(hours: 47, minutes: 10)),
        ),
        1,
      );
      expect(
        PremiumOffers.discountOpen(
          shown,
          shown.add(const Duration(hours: 47, minutes: 59)),
        ),
        isTrue,
      );
      expect(
        PremiumOffers.discountOpen(shown, shown.add(const Duration(hours: 48))),
        isFalse,
      );
      // A clock set back before the showing does not reopen it.
      expect(
        PremiumOffers.discountOpen(
          shown,
          shown.subtract(const Duration(days: 1)),
        ),
        isFalse,
      );
    });
  });

  group('plan offers', () {
    test('each offer sends its own token', () {
      final plan =
          BillingPlan(
            _product,
            'yearly',
            '₺499,99',
            'P1Y',
            'base-token',
            false,
            priceMicros: 499990000,
          ).withOffers(
            trialOfferToken: 'trial-token',
            discountOfferToken: 'discount-token',
            discountPrice: '₺299,99',
            discountPriceMicros: 299990000,
          );
      expect(plan.tokenFor(BillingOffer.base), 'base-token');
      expect(plan.tokenFor(BillingOffer.trial), 'trial-token');
      expect(plan.tokenFor(BillingOffer.discount), 'discount-token');
      expect(plan.playTrial, isTrue);
      expect(plan.hasDiscount, isTrue);
      expect(plan.discountPercent, 40);
    });

    test('without offers only the base plan', () {
      final plan = BillingPlan(
        _product,
        'yearly',
        '₺499,99',
        'P1Y',
        'base-token',
        false,
        priceMicros: 499990000,
      );
      expect(plan.playTrial, isFalse);
      expect(plan.hasDiscount, isFalse);
      expect(plan.discountPercent, isNull);
      expect(plan.tokenFor(BillingOffer.trial), isNull);
    });

    test('QA offers: yearly gets a trial and a 40% first year', () {
      final plans = BillingRepository.qaOfferPlans(const []);
      final y = plans.singleWhere((p) => p.id == 'yearly');
      expect(y.playTrial, isTrue);
      expect(y.discountPrice, '₺299,99');
      expect(y.discountPercent, 40);
      expect(plans.singleWhere((p) => p.id == 'monthly').playTrial, isFalse);
    });
  });
  group('offer again on every second open', () {
    test('a cold start or 30+ minutes away is an open', () {
      expect(PremiumOffers.countsAsOpen(cold: true), isTrue);
      expect(
        PremiumOffers.countsAsOpen(
          cold: false,
          away: const Duration(minutes: 29, seconds: 59),
        ),
        isFalse,
      );
      expect(
        PremiumOffers.countsAsOpen(
          cold: false,
          away: const Duration(minutes: 30),
        ),
        isTrue,
      );
      expect(PremiumOffers.countsAsOpen(cold: false), isFalse);
    });

    test('2nd, 4th, 6th open; never the first; never with Premium', () {
      final due = [
        for (var n = 1; n <= 6; n++)
          PremiumOffers.reopenDue(opens: n, premium: false),
      ];
      expect(due, [false, true, false, true, false, true]);
      expect(PremiumOffers.reopenDue(opens: 0, premium: false), isFalse);
      expect(PremiumOffers.reopenDue(opens: 2, premium: true), isFalse);
    });
  });
}
