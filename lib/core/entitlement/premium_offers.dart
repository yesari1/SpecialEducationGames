/// Pure timing rules of the 2.0.61 Premium offers: the trial-ending
/// reminders and the one-time first-year discount after a trial.
abstract final class PremiumOffers {
  /// The discount stays on offer this long from the first time it is shown.
  static const discountWindow = Duration(hours: 48);

  /// Reminder days after the trial start, at 18:30 local time.
  static const reminderDays = [5, 6];
  static const reminderHour = 18, reminderMinute = 30;

  /// Start of the trial that is running at [now]: the in-app trial
  /// ([inAppStart] until [inAppEnd]) or Play's free week ([playStart]).
  static DateTime? runningTrialStart({
    required DateTime now,
    DateTime? inAppStart,
    DateTime? inAppEnd,
    DateTime? playStart,
    int playDays = 7,
  }) {
    if (playStart != null &&
        now.isBefore(playStart.add(Duration(days: playDays)))) {
      return playStart;
    }
    if (inAppStart != null && inAppEnd != null && now.isBefore(inAppEnd)) {
      return inAppStart;
    }
    return null;
  }

  /// The two reminders of a trial started at [start] (local time), those
  /// still ahead of [now]; index 0 = "2 days left", 1 = "last day".
  static List<(int, DateTime)> reminderTimes(DateTime start, DateTime now) {
    final local = start.toLocal();
    return [
      for (var i = 0; i < reminderDays.length; i++)
        (
          i,
          DateTime(
            local.year,
            local.month,
            local.day + reminderDays[i],
            reminderHour,
            reminderMinute,
          ),
        ),
    ].where((r) => r.$2.isAfter(now)).toList();
  }

  /// Below this much play since the trial start no reminder is planned.
  static const reminderMinMinutes = 10;

  /// The reminders to plan now: the trial's two times still ahead of [now],
  /// without those already [fired] (each fires at most once per trial, even
  /// if the clock is set back), and none under [reminderMinMinutes] of play.
  static List<(int, DateTime)> reminderPlan({
    required DateTime start,
    required DateTime now,
    required int minutesPlayed,
    Set<int> fired = const {},
  }) {
    if (minutesPlayed < reminderMinMinutes) return const [];
    return reminderTimes(
      start,
      now,
    ).where((r) => !fired.contains(r.$1)).toList();
  }

  /// Reminders planned earlier ([planned]: index → time) whose time has come
  /// are counted as shown.
  static Set<int> firedFrom(Map<int, DateTime> planned, DateTime now) => {
    for (final e in planned.entries)
      if (!e.value.isAfter(now)) e.key,
  };

  /// A trial ended and nothing was bought: the in-app trial is over
  /// ([inAppEnd] passed, or ended early) or Play's free week passed with no
  /// active subscription. [premium]: any access right now (paid or granted).
  static bool trialEndedUnpaid({
    required DateTime now,
    required bool premium,
    DateTime? inAppEnd,
    bool inAppEndedEarly = false,
    DateTime? playStart,
    int playDays = 7,
  }) {
    if (premium) return false;
    final inApp =
        inAppEnd != null && (inAppEndedEarly || !now.isBefore(inAppEnd));
    final play =
        playStart != null &&
        !now.isBefore(playStart.add(Duration(days: playDays)));
    return inApp || play;
  }

  /// The discount is on offer: first shown at [shownAt], 48 hours ago at most.
  static bool discountOpen(DateTime? shownAt, DateTime now) =>
      shownAt != null &&
      !now.isBefore(shownAt.subtract(const Duration(minutes: 5))) &&
      now.isBefore(shownAt.add(discountWindow));

  /// Back in the app after this long away counts as a new open.
  static const reopenAway = Duration(minutes: 30);

  /// A cold start, or a return after [reopenAway] or more in the background.
  static bool countsAsOpen({required bool cold, Duration? away}) =>
      cold || (away != null && away >= reopenAway);

  /// The offer opens again on every second app open ([opens] counted from
  /// 1; the first open is onboarding's own offer), only without Premium.
  static bool reopenDue({required int opens, required bool premium}) =>
      !premium && opens >= 2 && opens.isEven;

  /// Whole hours left of the offer, counting a started hour (at least 1).
  static int hoursLeft(DateTime shownAt, DateTime now) {
    final left = shownAt.add(discountWindow).difference(now);
    if (left <= Duration.zero) return 0;
    return (left.inMinutes / 60).ceil().clamp(1, discountWindow.inHours);
  }
}
