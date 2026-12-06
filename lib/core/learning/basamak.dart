import 'age_band.dart';

/// The child's starting step ("başlangıç basamağı", Yunus, 4 Dec 2026): what
/// the child can do today, not the age, decides how a game is presented.
///
/// 1 Keşif: touch, look, listen; one or two choices, the hint at once.
/// 2 Tanıma: matching, "show me", first words; two choices.
/// 3 Kavram: groups, counting to five, feelings; three choices.
/// 4 Okula ve hayata hazırlık: money, clock, letters; four choices.
///
/// Typical children get the step of their age (2–3 → 2, 4–5 → 3, 6+ → 4), so
/// nothing changes for them. A child in special education usually gets a
/// lower step from the four short skill questions of the first run. The
/// answers stay on the phone; only the step number goes to the account.
///
/// Profiles made before steps existed have no stored step: theirs is read
/// from the age band (with the parent's old easier/harder shift) and every
/// game plays exactly as it did ([isSet] is false). A stored step, from the
/// first run or chosen by the parent, also brings the step's round length,
/// game order and the step-1 support.
abstract final class Basamak {
  /// Survey key of the stored step (1–4).
  static const key = 'basamak';

  /// Earlier steps with the day they were chosen, newest last (on the phone).
  static const historyKey = 'basamakHistory';

  /// Survey keys of the first-run purpose and skill questions.
  static const purposeKey = 'purpose';
  static const understandKey = 'receptive';
  static const matchKey = 'skillMatch';
  static const imitateKey = 'skillImitate';
  static const requestKey = 'skillRequest';
  static const skillKeys = [understandKey, matchKey, imitateKey, requestKey];

  static const min = 1, max = 4;

  /// The step of an age: 2–3 → 2, 4–5 → 3, 6+ → 4.
  static int forAge(int years) => years <= 3
      ? 2
      : years <= 5
      ? 3
      : 4;

  /// The first two purposes ("special education at home", "speech and
  /// understanding") lead to the skill questions.
  static bool specialPath(Map<String, dynamic> survey) {
    final purpose = survey[purposeKey];
    return purpose == 0 || purpose == 1;
  }

  /// The step the first-run answers give. Skill answers are 0 "Henüz değil"
  /// (for the last one "Elimden tutar"), 1 "Bazen" ("Gösterir"), 2 "Evet"
  /// ("Söyler"). Understanding and matching decide: either one not yet → 1;
  /// sometimes, or only one of them yes → 2; everything yes → the age's step.
  static int? fromAnswers(Map<String, dynamic> survey) {
    final years = _years(survey);
    final byAge = years == null ? null : forAge(years);
    if (!specialPath(survey)) return byAge;
    int answer(String key) {
      final value = survey[key];
      return value is int ? value.clamp(0, 2) : 2;
    }

    final understand = answer(understandKey), match = answer(matchKey);
    if (understand == 0 || match == 0) return 1;
    final allYes =
        understand == 2 &&
        match == 2 &&
        answer(imitateKey) == 2 &&
        answer(requestKey) == 2;
    if (!allYes) return 2;
    return byAge ?? 3;
  }

  /// The child's step: the stored one, or for older profiles the one their
  /// age band (with the parent's shift) stands for. Null without an age.
  static int? of(Map<String, dynamic> survey) {
    final stored = survey[key];
    if (stored is int && stored >= min && stored <= max) return stored;
    final band = AgeBand.of(survey);
    return band == null ? null : const [2, 3, 4, 4][band.index];
  }

  /// Whether the step was chosen (first run or parent), not read from age.
  static bool isSet(Map<String, dynamic> survey) {
    final stored = survey[key];
    return stored is int && stored >= min && stored <= max;
  }

  /// The step a theme plays at: numbers one lower when the child cannot
  /// count yet (the counting answer lowers only Sayılar).
  static int? forTheme(Map<String, dynamic> survey, String? theme) {
    final step = of(survey);
    if (step == null) return null;
    if (theme == 'numbers' && survey['counting'] == 0 && isSet(survey)) {
      return (step - 1).clamp(min, max);
    }
    return step;
  }

  /// The age band games are drawn with for this step: 1 and 2 the first
  /// band (2 choices), 3 the second (3), 4 the school bands (4; an 8+ child
  /// keeps practice). For a step read from age this is exactly the old band.
  static AgeBand? band(Map<String, dynamic> survey, {String? theme}) {
    final step = forTheme(survey, theme);
    if (step == null) return AgeBand.of(survey);
    final age = AgeBand.of(survey);
    if (!isSet(survey)) return age;
    return switch (step) {
      1 || 2 => AgeBand.firstSteps,
      3 => AgeBand.explore,
      _ =>
        age != null && age.index >= AgeBand.schoolReady.index
            ? age
            : AgeBand.schoolReady,
    };
  }

  /// Questions per game for a chosen step (3, 5, 6, 8); null keeps the
  /// family's or the old length.
  static int? rounds(Map<String, dynamic> survey) =>
      isSet(survey) ? const [3, 5, 6, 8][of(survey)! - 1] : null;

  /// Seconds before the first automatic hint for a chosen step: at once on
  /// step 1 (errorless), then 3, 5 and 8.
  static int? hintSeconds(Map<String, dynamic> survey) =>
      isSet(survey) ? const [1, 3, 5, 8][of(survey)! - 1] : null;

  /// Step 1 plays without dragging (a tap brings the object), one word as
  /// the question, a short calm celebration.
  static bool discovery(Map<String, dynamic> survey) =>
      isSet(survey) && of(survey) == 1;

  /// Step 2 drags with a strong pull to the right place.
  static bool magnet(Map<String, dynamic> survey) =>
      isSet(survey) && of(survey) == 2;

  /// Games that come first on a theme page at each chosen step.
  /// (Plan table: 1 Öğren, Evet mi Hayır mı?, Sen de Yap; 2 Bul, Aynısını
  /// Bul, Gölgesini Bul, Eşini Bul; 3 Hangi Grupta?, Sepete Koy, Önce
  /// Hangisi?, the feelings games; 4 money and clock, letters, concepts.)
  static const preferred = <int, Set<String>>{
    1: {'G02', 'G55', 'G81', 'G85'},
    2: {'G01', 'G14', 'G15', 'G79'},
    3: {'G04', 'G23', 'G82', 'G44', 'G45', 'G46', 'G77'},
    4: {
      'G95', 'G96', 'G97', 'G98', 'G102', 'G103', 'G99', 'G100', 'G101', //
      'G92', 'G93', 'G83',
    },
  };

  /// Adds today's step to the history kept with the survey.
  static List<Map<String, dynamic>> withHistory(
    Map<String, dynamic> survey,
    int step,
    DateTime now,
  ) {
    final day =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final old = survey[historyKey];
    final history = <Map<String, dynamic>>[
      if (old is List)
        for (final e in old)
          if (e is Map) Map<String, dynamic>.from(e),
    ];
    if (history.isNotEmpty && history.last['step'] == step) return history;
    history.add({'step': step, 'day': day});
    return history.length > 24
        ? history.sublist(history.length - 24)
        : history;
  }

  static int? _years(Map<String, dynamic> survey) {
    final years = survey['ageYears'];
    if (years is int) return years;
    final legacy = survey['age'];
    if (legacy is int && legacy >= 0 && legacy <= 3) {
      return const [2, 4, 6, 8][legacy];
    }
    return null;
  }
}

/// "Ready for the next step?" (family area): the last [window] answers of
/// the profile, at least 80% right on the first try without any hint.
abstract final class BasamakReadiness {
  static const window = 30;
  static const threshold = .8;

  /// [independent] per answer, oldest first.
  static bool ready(int step, List<bool> independent) {
    if (step >= Basamak.max || independent.length < window) return false;
    final recent = independent.sublist(independent.length - window);
    return recent.where((x) => x).length / window >= threshold;
  }
}
