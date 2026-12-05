import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:special_education_games/app/theme/tokens.dart';
import 'package:special_education_games/core/auth/family_auth.dart';
import 'package:special_education_games/features/family/family_account_card.dart';
import 'package:special_education_games/l10n/app_localizations.dart';

class _Backend implements FamilyAuthBackend, FamilyAppleAuthBackend {
  @override
  bool get appleAvailable => true;
  @override
  Future<FamilyAccount?> restore() async => null;
  @override
  Future<FamilyAccount?> signIn() async =>
      const FamilyAccount('parent-g', provider: 'google.com');
  @override
  Future<FamilyAccount?> signInWithApple() async =>
      const FamilyAccount('parent-a', provider: 'apple.com');
  @override
  Future<void> signOut() async {}
  @override
  void cancelPending() {}
}

void main() {
  testWidgets('Apple and Google full width alike; Apple sign-in says Apple', (
    tester,
  ) async {
    final auth = FamilyAuth(backend: _Backend(), parentAuthorized: () => true);
    addTearDown(auth.dispose);
    final l10n = lookupAppLocalizations(const Locale('en'));
    await tester.pumpWidget(
      MaterialApp(
        theme: segTheme(),
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SingleChildScrollView(
            child: FamilyAccountCard(auth: auth, turkish: false, flat: true),
          ),
        ),
      ),
    );
    final apple = find.byKey(const ValueKey('family-account-apple'));
    final google = find.byKey(const ValueKey('family-account-google'));
    expect(tester.getSize(apple), tester.getSize(google));
    final buttonSize = tester.getSize(google);

    await tester.tap(apple);
    await tester.pumpAndSettle();
    expect(find.text(l10n.familyAccountSignedInApple), findsOneWidget);
    expect(find.text(l10n.familyAccountSignedIn), findsNothing);
    expect(find.text(l10n.familyAccountSignInDone), findsOneWidget);
    final signOut = find.byKey(const ValueKey('family-account-sign-out'));
    expect(tester.getSize(signOut), buttonSize);
  });
}
