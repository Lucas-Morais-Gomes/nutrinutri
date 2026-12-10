import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';

class FakeClock extends Clock {
  DateTime value = DateTime(2026, 12, 10, 10);

  @override
  DateTime now() => value;
}

class FakeDiaryWriter implements WorkoutDiaryWriter {
  final List<DiaryEntry> entries = [];

  @override
  Future<void> add(DiaryEntry entry) async {
    entries.add(entry);
  }
}
