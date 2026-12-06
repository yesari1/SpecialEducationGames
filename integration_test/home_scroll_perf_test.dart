import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:special_education_games/app/app_state.dart';
import 'package:special_education_games/app/theme/tokens.dart';
import 'package:special_education_games/core/audio/audio_service.dart';
import 'package:special_education_games/core/content/content_repository.dart';
import 'package:special_education_games/core/db/app_database.dart';
import 'package:special_education_games/features/child_home/home_screen.dart';
import 'package:special_education_games/l10n/app_localizations.dart';

/// Frame times while the home is scrolled (Yunus, 6 Dec 2026: the home felt
/// slightly janky). Run in profile mode on a device:
/// flutter drive --profile --driver=test_driver/integration_test.dart
///   --target=integration_test/home_scroll_perf_test.dart
/// The summary is in build/integration_response_data.json.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('home scroll frame times', (tester) async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
    ]);
    print('PERF start');
    final content = (await tester.runAsync(ContentRepository.load))!;
    print('PERF content loaded');
    final state = AppState(
      content,
      AppDatabase.forTesting(NativeDatabase.memory()),
      AudioService(),
    );
    await tester.runAsync(state.load);
    await tester.runAsync(() async {
      state.unlockFamily();
      await state.createProfile('Ali', 'cat', {'gender': 'boy', 'basamak': 3});
      state.lockFamily(); // Ends the real five-minute parent timer.
    });
    print('PERF profile made');
    state
      ..introduction = false
      ..locale = 'tr'
      ..homeTab = HomeTab.learn;
    state.audio.enabled = false;
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: segTheme(),
        locale: const Locale('tr'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: HomeScreen(state: state),
      ),
    );
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
    // Let the first pictures load before measuring.
    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 3)));
    await tester.pump();

    print('PERF measuring');
    await binding.watchPerformance(() async {
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;
      final middle = Offset(size.width / 2, size.height * .55);
      for (var round = 0; round < 3; round++) {
        // Down the rows, sideways along a row, and back.
        for (final move in [
          const Offset(0, -500),
          const Offset(-900, 0),
          const Offset(-900, 0),
          const Offset(0, -500),
          const Offset(-900, 0),
          const Offset(900, 0),
          const Offset(0, 500),
          const Offset(900, 0),
          const Offset(0, 500),
        ]) {
          await tester.flingFrom(middle, move, 1500);
          for (var i = 0; i < 40; i++) {
            await tester.pump(const Duration(milliseconds: 16));
          }
        }
      }
    }, reportKey: 'home_scroll');
    final r = (binding.reportData!['home_scroll'] as Map).entries.where(
      (e) => e.key.contains('frame') || e.key.contains('missed'),
    );
    print('PERF RESULT ${jsonEncode(Map.fromEntries(r))}');
  });
}
