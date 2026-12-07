// Run explicitly: flutter test tools/basamak_shot_test.dart --update-goldens
// QA of the Basamak update (Dec 2026): the opening of every new game card,
// the park games and the home rows, for Ali and Ayşe, in Turkish and
// English, on a small and a large phone (landscape); the family report on a
// phone (portrait). Writes artifacts/claude/basamak-qa/<size>/<who>-<lang>/.
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:special_education_games/app/app_state.dart';
import 'package:special_education_games/app/theme/tokens.dart';
import 'package:special_education_games/core/audio/audio_service.dart';
import 'package:special_education_games/core/content/content_repository.dart';
import 'package:special_education_games/core/db/app_database.dart';
import 'package:special_education_games/features/child_home/home_screen.dart';
import 'package:special_education_games/features/family/family_screen.dart';
import 'package:special_education_games/features/game/game_screen.dart';
import 'package:special_education_games/features/park/busy_board_screen.dart';
import 'package:special_education_games/features/park/calm_screen.dart';
import 'package:special_education_games/features/park/draw_screen.dart';
import 'package:special_education_games/features/park/puzzle_screen.dart';
import 'package:special_education_games/l10n/app_localizations.dart';

const games = [
  // Phase 1
  ('food', 'G04'), ('food', 'G23'), ('cleaning', 'G01'), ('cleaning', 'G15'),
  ('clothes', 'G01'), ('clothes', 'G14'), ('clothes', 'G15'),
  ('kitchen', 'G01'), ('kitchen', 'G15'), ('kitchen', 'G17'),
  ('jobs', 'G01'), ('jobs', 'G14'), ('nature', 'G01'), ('nature', 'G14'),
  ('nature', 'G17'), ('music', 'G14'), ('emotions', 'G77'),
  ('numbers', 'G78'), ('school', 'G02'), ('school', 'G01'), ('school', 'G14'),
  ('school', 'G15'), ('school', 'G17'), ('school', 'G33'),
  // Phase 2
  ('animals', 'G79'), ('animals', 'G80'), ('animals', 'G81'),
  ('produce', 'G79'), ('produce', 'G80'), ('produce', 'G81'),
  ('vehicles', 'G79'), ('vehicles', 'G80'), ('vehicles', 'G81'),
  ('home', 'G80'), ('home', 'G86'), ('home', 'G87'), ('school', 'G79'),
  ('clothes', 'G82'), ('kitchen', 'G82'), ('nature', 'G82'),
  ('colors', 'G81'), ('shapes', 'G79'), ('shapes', 'G90'), ('shapes', 'G88'),
  ('numbers', 'G89'), ('numbers', 'G91'), ('concepts', 'G02'),
  ('concepts', 'G92'), ('concepts', 'G93'), ('concepts', 'G83'),
  ('emotions', 'G84'), ('actions', 'G02'), ('actions', 'G01'),
  ('actions', 'G85'), ('actions', 'G94'),
  // Phase 3
  ('money', 'G02'), ('money', 'G95'), ('money', 'G96'), ('money', 'G97'),
  ('money', 'G98'), ('money', 'G102'), ('money', 'G103'),
  ('letters', 'G02'), ('letters', 'G99'),
  ('letters', 'G100'), ('letters', 'G101'),
];

const only = String.fromEnvironment('only');

void main() {
  testWidgets('basamak qa', (tester) async {
    await tester.runAsync(() async {
      for (final entry in {
        'Nunito': 'assets/fonts/Nunito.ttf',
        'MaterialIcons': 'fonts/MaterialIcons-Regular.otf',
      }.entries) {
        await (FontLoader(
          entry.key,
        )..addFont(rootBundle.load(entry.value))).load();
      }
    });
    final state = (await tester.runAsync(() async {
      final s = AppState(
        await ContentRepository.load(),
        AppDatabase.forTesting(NativeDatabase.memory()),
        AudioService(),
      );
      await s.load();
      await s.createProfile('Ali', 'cat', {'gender': 'boy', 'basamak': 3});
      // Premium survives every reload (profile switch, seeded answers).
      await s.db.setPreference('premium.active', 'true');
      await s.db.setPreference(
        'premium.lastConfirmedAt',
        DateTime.now().toIso8601String(),
      );
      s.entitlement
        ..storeActive = true
        ..lastConfirmedAt = DateTime.now();
      return s;
    }))!;
    state
      ..introduction = false
      ..hintSeconds = 0;
    state.audio.enabled = false;

    Future<void> shot(Widget home, String lang, String path) async {
      state.locale = lang;
      await tester.pumpWidget(
        RepaintBoundary(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: segTheme(),
            locale: Locale(lang),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: home,
          ),
        ),
      );
      for (var i = 0; i < 8; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 120)),
        );
        await tester.pump(const Duration(milliseconds: 300));
      }
      await expectLater(
        find.byType(RepaintBoundary).first,
        matchesGoldenFile('../artifacts/claude/basamak-qa/$path.png'),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
    }

    const sizes = {
      'small': (Size(1600, 720), 2.0),
      'large': (Size(2424, 1080), 2.625),
    };
    for (final who in only == 'family' ? const <String>[] : ['boy', 'girl']) {
      if (who == 'girl') {
        await tester.runAsync(
          () async {
            state.unlockFamily();
            await state.createProfile('Ayşe', 'cat', {
              'gender': 'girl',
              'basamak': 3,
            });
            state.unlockFamily();
            await state.selectProfile(
              state.profiles.firstWhere((p) => p.nickname == 'Ayşe'),
            );
            state.lockFamily(); // Ends the real five-minute parent timer.
          },
        );
        expect(state.activeSurvey['gender'], 'girl');
      }
      for (final lang in ['tr', 'en']) {
        for (final MapEntry(key: size, value: (physical, ratio))
            in sizes.entries) {
          tester.view.devicePixelRatio = ratio;
          tester.view.physicalSize = physical;
          final dir = '$size/$who-$lang';
          for (final (theme, game) in games) {
            if (only.isNotEmpty && !only.split(',').contains('$theme-$game')) {
              continue;
            }
            await shot(
              GameScreen(
                state: state,
                themeId: theme,
                gameId: game,
                difficulty: Difficulty.medium,
              ),
              lang,
              '$dir/$theme-$game',
            );
          }
          if (only.isEmpty) {
            for (final (name, screen) in [
              ('park-draw', DrawScreen(state: state)),
              ('park-busy', BusyBoardScreen(state: state)),
              ('park-calm', CalmScreen(state: state)),
              ('park-mypuzzle', PuzzleScreen(state: state, ownPhoto: true)),
            ]) {
              await shot(screen, lang, '$dir/$name');
            }
            for (final (row, offset) in [(0, 0.0), (1, 295.0), (2, 590.0)]) {
              state
                ..homeTab = HomeTab.learn
                ..homeLearnOffset = offset;
              await shot(HomeScreen(state: state), lang, '$dir/home-$row');
            }
          }
        }
      }
    }

    // The family report, upright, with some weeks of answers.
    if (only.isEmpty || only == 'family') {
      await tester.runAsync(() async {
        state.unlockFamily();
        await state.selectProfile(
          state.profiles.firstWhere((p) => p.nickname == 'Ali'),
        );
        final now = DateTime.now();
        final id = state.active!.id;
        var n = 0;
        for (var day = 0; day < 120; day += 2) {
          final at = now.subtract(Duration(days: day, hours: 1));
          for (final (theme, game) in games.take(30)) {
            if ((day + n++) % 5 != 0) continue;
            await state.db
                .into(state.db.trials)
                .insert(
                  TrialsCompanion.insert(
                    profileId: id,
                    themeId: theme,
                    gameId: game,
                    targetId: '$theme.x',
                    difficulty: 'medium',
                    wrongCount: (day + n) % 4 == 0 ? 1 : 0,
                    maxHint: day < 20 ? (n % 6 == 0 ? 1 : 0) : (n % 3 == 0 ? 2 : 0),
                    latencyMs: 1800 + (n % 7) * 300,
                    idleMs: Value(900 + (n % 5) * 400),
                    activeMs: const Value(6000),
                    selectedIds: '[]',
                    at: at,
                  ),
                );
          }
          await state.db
              .into(state.db.gameSessions)
              .insert(
                GameSessionsCompanion.insert(
                  id: 'shot-$day',
                  profileId: id,
                  themeId: 'animals',
                  gameId: 'G01',
                  difficulty: 'medium',
                  startedAt: at,
                  activeMs: Value(240000 + (day % 7) * 60000),
                  completed: const Value(true),
                ),
              );
        }
        await state.load();
      });
      // The family area's survey and rating cards would cover the report.
      state
        ..surveyDone = true
        ..ratingDone = true;
      tester.view.devicePixelRatio = 2.625;
      // A tall phone page: the whole report in one picture.
      tester.view.physicalSize = const Size(1080, 12000);
      for (final lang in ['tr', 'en']) {
        await shot(FamilyScreen(state: state), lang, 'family/report-$lang');
      }
    }
    state
      ..lockFamily()
      ..dispose();
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux), timeout: const Timeout(Duration(hours: 2)));
}
