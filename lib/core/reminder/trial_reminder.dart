import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'play_reminder.dart';

/// Debug/profile QA only: `--dart-define=QA_TRIAL_NOTIFY=true` shows both
/// trial-ending notifications once per install, 10 and 20 seconds after the
/// first planning (never in release builds: kReleaseMode).
const qaTrialNotify = !kReleaseMode && bool.fromEnvironment('QA_TRIAL_NOTIFY');

/// The two "your trial is ending" notifications (day 5 and day 6 of the
/// free trial, 18:30). Local only; shown only when notifications are
/// already allowed (this never asks for permission).
class TrialReminder {
  static const _firstId = 7300;
  static const _channel = 'trial_reminder';

  final FlutterLocalNotificationsPlugin _plugin;
  Future<bool>? _ready;

  TrialReminder({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  Future<bool> _init() => _ready ??= () async {
    try {
      final ready = await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      );
      return Platform.isIOS || (ready ?? false);
    } catch (_) {
      return false;
    }
  }();

  /// Notifications are allowed already (no dialog).
  Future<bool> _allowed() async {
    try {
      if (Platform.isIOS) {
        final ios = _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >();
        return (await ios?.checkPermissions())?.isEnabled ?? false;
      }
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await android?.areNotificationsEnabled() ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Drops the planned (and shown) reminders, except the indexes in [keep].
  Future<void> cancel({Set<int> keep = const {}}) async {
    if (!PlayReminder.supported || !await _init()) return;
    try {
      for (var i = 0; i < 2; i++) {
        if (!keep.contains(i)) await _plugin.cancel(id: _firstId + i);
      }
    } catch (_) {}
  }

  /// Replaces the planned notifications with [items] (index 0 or 1, time,
  /// title, body); one-off, never repeating. [keep]: already shown ones.
  Future<void> schedule(
    List<(int, DateTime, String, String)> items, {
    required String channel,
    Set<int> keep = const {},
  }) async {
    if (!PlayReminder.supported || !await _init()) return;
    await cancel(keep: keep);
    if (items.isEmpty || !await _allowed()) return;
    try {
      for (final (index, at, title, body) in items) {
        // The whole sentence, not cut after one line.
        final details = NotificationDetails(
          android: AndroidNotificationDetails(
            _channel,
            channel,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            styleInformation: BigTextStyleInformation(body),
          ),
          iOS: const DarwinNotificationDetails(),
        );
        await _plugin.zonedSchedule(
          id: _firstId + index,
          title: title,
          body: body,
          scheduledDate: tz.TZDateTime.from(at, tz.UTC),
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (_) {
      // A reminder is a nicety; never let it break the app.
    }
  }
}
