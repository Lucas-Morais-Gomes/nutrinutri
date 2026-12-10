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
}
