// Run explicitly: flutter test tools/account_page_shot_test.dart
// The Account page, signed out and signed in with Apple (TR, phone).
import 'dart:io';
import 'dart:ui' as ui;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:special_education_games/app/app_state.dart';
import 'package:special_education_games/app/theme/tokens.dart';
import 'package:special_education_games/core/audio/audio_service.dart';
import 'package:special_education_games/core/auth/family_auth.dart';
import 'package:special_education_games/core/content/content_repository.dart';
import 'package:special_education_games/core/db/app_database.dart';
import 'package:special_education_games/features/family/family_account_screen.dart';
import 'package:special_education_games/l10n/app_localizations.dart';

class _Backend implements FamilyAuthBackend, FamilyAppleAuthBackend {
  @override
  bool get appleAvailable => true;
  @override
  Future<FamilyAccount?> restore() async => null;
  @override
  Future<FamilyAccount?> signIn() async =>
      const FamilyAccount('g', provider: 'google.com', email: 'veli@example.com');
  @override
  Future<FamilyAccount?> signInWithApple() async =>
      const FamilyAccount('a', provider: 'apple.com', email: 'veli@icloud.com');
  @override
  Future<void> signOut() async {}
  @override
  void cancelPending() {}
}

void main() {
  testWidgets('account page shots', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    await tester.runAsync(() async {
      for (final e in {
        'Nunito': 'assets/fonts/Nunito.ttf',
        'MaterialIcons': 'fonts/MaterialIcons-Regular.otf',
      }.entries) {
        await (FontLoader(e.key)..addFont(rootBundle.load(e.value))).load();
      }
    });
    tester.view.devicePixelRatio = 3;
    tester.view.physicalSize = const Size(1179, 6400);
    final state = (await tester.runAsync(() async {
      final s = AppState(
        await ContentRepository.load(),
        AppDatabase.forTesting(NativeDatabase.memory()),
        AudioService(),
      );
      await s.load();
      await s.createProfile('Deniz', 'cat', {});
      s.audio.enabled = false;
      s.sound = false;
      return s;
    }))!;
    state.locale = 'tr';
    state.unlockFamily();
    final auth = FamilyAuth(backend: _Backend(), parentAuthorized: () => true);
    Future<void> shot(String name) async {
      await tester.pumpWidget(RepaintBoundary(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: segTheme(),
          locale: const Locale('tr'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: FamilyAccountScreen(key: ValueKey(name), state: state, auth: auth),
        ),
      ));
      for (var i = 0; i < 6; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
        await tester.pump(const Duration(milliseconds: 300));
      }
      final b = tester.renderObject<RenderRepaintBoundary>(find.byType(RepaintBoundary).first);
      await tester.runAsync(() async {
        final img = await b.toImage(pixelRatio: 1.5);
        final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
        File('artifacts/claude/account-page/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
    await shot('1-signed-out');
    await tester.runAsync(auth.signInWithApple);
    await shot('2-apple');
    state.lockFamily();
    debugDefaultTargetPlatformOverride = null;
  });
}
