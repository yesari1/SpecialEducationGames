import '../db/app_database.dart';

class ReportDay {
  final DateTime date;
  final List<Trial> trials;
  final List<GameSession> sessions;
  const ReportDay(this.date, this.trials, this.sessions);
  double get minutes =>
      sessions.fold<int>(0, (sum, x) => sum + x.activeMs) / 60000;
  double? get independence =>
      trials.isEmpty ? null : trials.where(independent).length / trials.length;
  double? get latencySeconds => trials.isEmpty
      ? null
      : trials.fold<int>(0, (sum, x) => sum + x.latencyMs) /
            trials.length /
            1000;
  double? get idleSeconds => trials.isEmpty
      ? null
      : trials.fold<int>(0, (sum, x) => sum + x.idleMs) / trials.length / 1000;

  /// The share of answers given with a hint.
  double? get hintShare => trials.isEmpty
      ? null
      : trials.where((t) => t.maxHint > 0).length / trials.length;
  static bool independent(Trial t) => t.maxHint == 0 && t.wrongCount == 0;
}

class LearningReport {
  /// The columns of the charts: the last 7 days, or with [monthly] the last
  /// 6 calendar months (each [ReportDay.date] is then the 1st of the month).
  final List<ReportDay> days;
  final bool monthly;

  /// The period the trends compare with: the 7 days before the week, or the
  /// month before this one.
  late final List<Trial> previousTrials;

  /// The period the trends look at: the whole week, or this month.
  late final List<Trial> currentTrials;

  LearningReport(
    List<Trial> trials,
    List<GameSession> sessions,
    DateTime now, {
    this.monthly = false,
  }) : days = List.generate(monthly ? 6 : 7, (i) {
         final date = monthly
             ? DateTime(now.year, now.month - 5 + i)
             : DateTime(now.year, now.month, now.day - 6 + i);
         final next = monthly
             ? DateTime(date.year, date.month + 1)
             : DateTime(date.year, date.month, date.day + 1);
         bool onDay(DateTime time) =>
             !time.isBefore(date) && time.isBefore(next) && !time.isAfter(now);
         return ReportDay(
           date,
           trials.where((x) => onDay(x.at)).toList(),
           sessions.where((x) => onDay(x.startedAt)).toList(),
         );
       }) {
    if (monthly) {
      currentTrials = days.last.trials;
      previousTrials = days[days.length - 2].trials;
    } else {
      final start = DateTime(now.year, now.month, now.day - 6);
      final previousStart = DateTime(start.year, start.month, start.day - 7);
      currentTrials = this.trials;
      previousTrials = trials
          .where((x) => !x.at.isBefore(previousStart) && x.at.isBefore(start))
          .toList();
    }
  }
  List<Trial> get trials => days.expand((x) => x.trials).toList();
  int get completedRounds =>
      days.expand((x) => x.sessions).where((x) => x.completed).length;
  double get minutes => days.fold<double>(0, (sum, d) => sum + d.minutes);
  List<Trial> forSkill(String skill) =>
      trials.where((x) => skillOf(x) == skill).toList();
  double? skillTrend(String skill) {
    final current = currentTrials.where((x) => skillOf(x) == skill).toList();
    final previous = previousTrials.where((x) => skillOf(x) == skill).toList();
    if (current.length < 3 || previous.length < 3) return null;
    return current.where(ReportDay.independent).length / current.length -
        previous.where(ReportDay.independent).length / previous.length;
  }

  /// How much more (positive) or less often a hint was needed than in the
  /// period before; null without enough answers in both.
  double? get hintTrend {
    if (currentTrials.length < 3 || previousTrials.length < 3) return null;
    double share(List<Trial> x) =>
        x.where((t) => t.maxHint > 0).length / x.length;
    return share(currentTrials) - share(previousTrials);
  }

  /// The skill area an answer counts for: the game decides, except that
  /// every game of the feelings theme is social and emotional.
  static String? skillOf(Trial trial) => trial.themeId == 'emotions'
      ? 'social_emotional'
      : gameSkills[trial.gameId];

  static const skillNames = {
    'matching': ['Eşleme', 'Matching'],
    'receptive_language': ['Söyleneni anlama', 'Understanding words'],
    'naming': ['Adlandırma ve kelime', 'Naming and vocabulary'],
    'imitation': ['Taklit', 'Imitation'],
    'concepts': ['Kavramlar', 'Concepts'],
    'numbers': ['Sayılar', 'Numbers'],
    'sequence_attention': ['Sıralama ve dikkat', 'Sequencing and attention'],
    'social_emotional': ['Sosyal-duygusal', 'Social and emotional'],
    'daily_living': ['Günlük yaşam', 'Daily living'],
    'fine_motor': ['İnce motor', 'Fine motor'],
  };
  static const gameSkills = {
    // Eşleme
    'G14': 'matching', 'G15': 'matching', 'G80': 'matching',
    'G40': 'matching', 'G41': 'matching', 'G43': 'matching',
    // Söyleneni anlama
    'G01': 'receptive_language', 'G10': 'receptive_language',
    'G11': 'receptive_language', 'G47': 'receptive_language',
    'G74': 'receptive_language', 'G81': 'receptive_language',
    // Adlandırma ve kelime
    'G02': 'naming', 'G99': 'naming', 'G101': 'naming',
    // Taklit
    'G75': 'imitation', 'G85': 'imitation',
    // Kavramlar
    'G04': 'concepts', 'G23': 'concepts', 'G48': 'concepts',
    'G68': 'concepts', 'G70': 'concepts', 'G73': 'concepts',
    'G83': 'concepts', 'G86': 'concepts', 'G90': 'concepts',
    'G92': 'concepts', 'G93': 'concepts', 'G103': 'concepts',
    // Sayılar
    'G33': 'numbers', 'G34': 'numbers', 'G35': 'numbers', 'G36': 'numbers',
    'G37': 'numbers', 'G38': 'numbers', 'G78': 'numbers', 'G95': 'numbers',
    'G96': 'numbers', 'G97': 'numbers', 'G98': 'numbers', 'G102': 'numbers',
    // Sıralama ve dikkat
    'G17': 'sequence_attention', 'G79': 'sequence_attention',
    'G82': 'sequence_attention', 'G91': 'sequence_attention',
    'G71': 'sequence_attention', 'G72': 'sequence_attention',
    // Sosyal-duygusal
    'G44': 'social_emotional', 'G45': 'social_emotional',
    'G46': 'social_emotional', 'G77': 'social_emotional',
    'G84': 'social_emotional', 'G69': 'social_emotional',
    // Günlük yaşam
    'G49': 'daily_living', 'G60': 'daily_living', 'G61': 'daily_living',
    'G62': 'daily_living', 'G63': 'daily_living', 'G64': 'daily_living',
    'G65': 'daily_living', 'G66': 'daily_living', 'G67': 'daily_living',
    'G87': 'daily_living', 'G94': 'daily_living',
    // İnce motor
    'G42': 'fine_motor', 'G55': 'fine_motor', 'G88': 'fine_motor',
    'G89': 'fine_motor', 'G100': 'fine_motor',
  };
}

class ItemLearningSummary {
  final String itemId;
  final List<Trial> observations;
  ItemLearningSummary(this.itemId, Iterable<Trial> trials)
    : observations = trials.toList()..sort((a, b) => a.at.compareTo(b.at));
  int get independentStreak {
    var count = 0;
    for (final trial in observations.reversed) {
      if (!ReportDay.independent(trial)) break;
      count++;
    }
    return count;
  }

  bool get independentlyAnswered => independentStreak >= 3;
  bool get needsSupport =>
      observations.length >= 3 &&
      observations.reversed
              .take(3)
              .where((x) => x.maxHint >= 3 || x.wrongCount >= 2)
              .length >=
          2;
  static List<ItemLearningSummary> fromTrials(
    List<Trial> trials,
    DateTime now,
  ) {
    final grouped = <String, List<Trial>>{};
    for (final trial in trials.where((x) => !x.at.isAfter(now))) {
      grouped.putIfAbsent(trial.targetId, () => []).add(trial);
    }
    return grouped.entries
        .map((x) => ItemLearningSummary(x.key, x.value))
        .toList()
      ..sort(
        (a, b) => b.observations.last.at.compareTo(a.observations.last.at),
      );
  }
}
