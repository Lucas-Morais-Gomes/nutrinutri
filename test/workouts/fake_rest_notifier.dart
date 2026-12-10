import 'package:nutrinutri/features/workouts/services/rest_notifier.dart';

class ScheduledRest {
  const ScheduledRest({
    required this.endsAt,
    required this.sound,
    required this.vibration,
    required this.title,
    required this.body,
  });

  final DateTime endsAt;
  final String sound;
  final bool vibration;
  final String title;
  final String body;
}

/// Records calls instead of touching the platform.
class FakeRestNotifier implements RestNotifier {
  final List<ScheduledRest> scheduled = [];
  bool cancelled = false;

  @override
  Future<void> schedule({
    required DateTime endsAt,
    required String sound,
    required bool vibration,
    required String title,
    required String body,
  }) async {
    cancelled = false;
    scheduled.add(
      ScheduledRest(
        endsAt: endsAt,
        sound: sound,
        vibration: vibration,
        title: title,
        body: body,
      ),
    );
  }

  @override
  Future<void> cancel() async {
    cancelled = true;
  }
}
