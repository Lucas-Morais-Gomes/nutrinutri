/// Notification channel id for a rest timer combination. Channels are
/// immutable on Android, so sound and vibration are part of the id.
String restChannelId(String sound, bool vibration) =>
    'rest_${sound}_${vibration ? 'vib' : 'silent'}';

/// Schedules/cancels the notification that fires when a rest ends.
abstract class RestNotifier {
  Future<void> schedule({
    required DateTime endsAt,
    required String sound,
    required bool vibration,
    required String title,
    required String body,
  });

  Future<void> cancel();

  /// Whether the system currently lets this app post notifications.
  Future<bool> areNotificationsEnabled() async => true;

  /// Asks the system for notification permission (Android 13+). Returns the
  /// resulting state, which can still be false if the user refused.
  Future<bool> requestPermission() async => areNotificationsEnabled();

  /// Whether exact alarms are allowed. Without them the rest alert still
  /// fires, but the system may delay it while the phone is idle.
  Future<bool> canScheduleExactAlarms() async => true;

  /// Opens the system screen where the user allows exact alarms.
  Future<bool> requestExactAlarms() async => canScheduleExactAlarms();

  /// Whether the system lets this app run outside battery optimizations.
  /// When false, some phones delay or drop alarms while the app is closed.
  Future<bool> isIgnoringBatteryOptimizations() async => true;

  /// Opens the system prompt to run without battery optimization.
  Future<bool> requestIgnoreBatteryOptimizations() async =>
      isIgnoringBatteryOptimizations();

  /// Opens this app's notification settings in the system, so a blocked
  /// permission can be turned back on after it was denied.
  Future<void> openNotificationSettings() async {}
}
