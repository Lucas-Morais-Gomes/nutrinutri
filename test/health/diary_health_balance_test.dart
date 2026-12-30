import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/sync_service.dart';
import 'package:nutrinutri/features/diary/data/diary_service.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

void main() {
  late AppDatabase db;
  late DiaryService diary;
  late HealthRepository health;

  final day = DateTime(2026, 12, 30);

  setUpAll(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    final deviceId = DeviceIdService(db);
    // SyncService creates a singleton GoogleSignIn; keep one per test process.
    diary = DiaryService(db, deviceId, SyncService(db: db));
    health = HealthRepository(db, deviceId);
  });

  tearDownAll(() => db.close());

  setUp(() async {
    await db.delete(db.diaryEntries).go();
    await db.delete(db.healthDays).go();
  });

  Future<void> addWorkout(double kcal, {DateTime? on}) async {
    await diary.addEntry(
      DiaryEntry(
        id: 'workout-${kcal.toInt()}-${(on ?? day).millisecondsSinceEpoch}',
        name: 'Treino',
        type: EntryType.exercise,
        timestamp: (on ?? day).add(const Duration(hours: 18)),
        metrics: {NutritionMetricType.calories: kcal},
      ),
    );
  }

  Future<void> addWatch(DailyHealthData data) async {
    await health.replaceRange(
      data.day,
      data.day,
      [data],
      written: HealthMetric.values.toSet(),
    );
  }

  test('relógio com mais calorias ativas que o treino manual prevalece', () async {
    await addWorkout(400);
    await addWatch(DailyHealthData(day: day, activeCalories: 550));

    final summary = await diary.getSummary(day);

    expect(summary['caloriesBurned'], 550);
    expect(summary['manualCaloriesBurned'], 400);
  });

  test('treino manual maior que as calorias ativas prevalece', () async {
    await addWorkout(400);
    await addWatch(DailyHealthData(day: day, activeCalories: 200));

    final summary = await diary.getSummary(day);

    expect(summary['caloriesBurned'], 400);
    expect(summary['manualCaloriesBurned'], 400);
  });

  test('deriva ativas de total - basal quando ativas ausentes', () async {
    await addWorkout(400);
    await addWatch(
      DailyHealthData(day: day, basalCalories: 1700, totalCalories: 2200),
    );

    final summary = await diary.getSummary(day);

    expect(summary['caloriesBurned'], 500);
  });

  test('sem linha de saúde usa o gasto manual', () async {
    await addWorkout(400);

    final summary = await diary.getSummary(day);

    expect(summary['caloriesBurned'], 400);
    expect(summary['manualCaloriesBurned'], 400);
  });

  test('sem treino manual usa as calorias ativas do relógio', () async {
    await addWatch(DailyHealthData(day: day, activeCalories: 320));

    final summary = await diary.getSummary(day);

    expect(summary['caloriesBurned'], 320);
    expect(summary['manualCaloriesBurned'], 0);
  });

  test('getDailyTotals aplica a regra dia a dia no intervalo', () async {
    final day2 = day.add(const Duration(days: 1));
    final day3 = day.add(const Duration(days: 2));
    await addWorkout(400, on: day);
    await addWatch(DailyHealthData(day: day, activeCalories: 550));
    await addWorkout(300, on: day2);
    await addWatch(DailyHealthData(day: day2, activeCalories: 100));
    await addWorkout(250, on: day3);

    final totals = await diary.getDailyTotals(day, day3);

    expect(totals[day]!['caloriesBurned'], 550);
    expect(totals[day2]!['caloriesBurned'], 300);
    expect(totals[day3]!['caloriesBurned'], 250);
  });
}
