import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

void main() {
  late AppDatabase db;
  late HealthRepository repository;

  final day1 = DateTime(2026, 12, 28);
  final day2 = DateTime(2026, 12, 29);
  final day3 = DateTime(2026, 12, 30);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = HealthRepository(db, DeviceIdService(db));
  });

  tearDown(() => db.close());

  test('replaceRange grava e getDay/getRange leem de volta', () async {
    await repository.replaceRange(day1, day2, [
      DailyHealthData(
        day: day1,
        activeCalories: 512.34,
        basalCalories: 1600.0,
        totalCalories: 2112.34,
        steps: 8432,
        avgHeartRate: 71.26,
        restingHeartRate: 58.0,
        sleepMinutes: 452,
      ),
      DailyHealthData(day: day2, steps: 1234, sleepMinutes: 400),
    ], written: HealthMetric.values.toSet());

    final first = await repository.getDay(day1);
    expect(first, isNotNull);
    expect(first!.activeCalories, 512.3);
    expect(first.basalCalories, 1600);
    expect(first.totalCalories, 2112.3);
    expect(first.steps, 8432);
    expect(first.avgHeartRate, 71.3);
    expect(first.restingHeartRate, 58);
    expect(first.sleepMinutes, 452);

    final range = await repository.getRange(day1, day3);
    expect(range.keys.toSet(), {day1, day2});
    expect(range[day2]!.steps, 1234);
    expect(await repository.getDay(day3), isNull);
  });

  test('escrita parcial atualiza só as métricas informadas e preserva o resto', () async {
    await repository.replaceRange(day1, day1, [
      DailyHealthData(
        day: day1,
        activeCalories: 300,
        steps: 5000,
        sleepMinutes: 420,
      ),
    ], written: HealthMetric.values.toSet());

    await repository.replaceRange(day1, day1, [
      DailyHealthData(day: day1, activeCalories: 350),
    ], written: {HealthMetric.activeCalories});

    final updated = await repository.getDay(day1);
    expect(updated!.activeCalories, 350);
    expect(updated.steps, 5000);
    expect(updated.sleepMinutes, 420);
    expect(updated.basalCalories, isNull);
  });

  test('dia do intervalo sem dados limpa apenas as métricas escritas', () async {
    await repository.replaceRange(day1, day1, [
      DailyHealthData(
        day: day1,
        activeCalories: 300,
        steps: 5000,
        sleepMinutes: 420,
      ),
    ], written: HealthMetric.values.toSet());

    await repository.replaceRange(day1, day1, [
      DailyHealthData(day: day1, activeCalories: 300),
    ], written: {HealthMetric.activeCalories, HealthMetric.steps});

    final updated = await repository.getDay(day1);
    expect(updated, isNotNull);
    expect(updated!.activeCalories, 300);
    expect(updated.steps, isNull);
    expect(updated.sleepMinutes, 420);
  });

  test('linha que fica sem nenhuma métrica é removida', () async {
    await repository.replaceRange(day1, day1, [
      DailyHealthData(day: day1, steps: 5000),
    ], written: HealthMetric.values.toSet());

    await repository.replaceRange(
      day1,
      day1,
      const [],
      written: {HealthMetric.steps},
    );

    expect(await repository.getDay(day1), isNull);
    final rows = await db.select(db.healthDays).get();
    expect(rows, isEmpty);
  });

  test('dias fora do intervalo são preservados', () async {
    await repository.replaceRange(day1, day1, [
      DailyHealthData(day: day1, activeCalories: 250, steps: 4000),
    ], written: HealthMetric.values.toSet());

    await repository.replaceRange(
      day2,
      day3,
      [DailyHealthData(day: day2, activeCalories: 600)],
      written: HealthMetric.values.toSet(),
    );

    final first = await repository.getDay(day1);
    expect(first!.activeCalories, 250);
    expect(first.steps, 4000);
  });

  test('métricas não concedidas não apagam dados antigos do dia', () async {
    await repository.replaceRange(day1, day1, [
      DailyHealthData(
        day: day1,
        activeCalories: 300,
        basalCalories: 1600,
        sleepMinutes: 430,
      ),
    ], written: HealthMetric.values.toSet());

    await repository.replaceRange(day1, day1, [
      DailyHealthData(day: day1, activeCalories: 420),
    ], written: {HealthMetric.activeCalories});

    final updated = await repository.getDay(day1);
    expect(updated!.activeCalories, 420);
    expect(updated.basalCalories, 1600);
    expect(updated.sleepMinutes, 430);
  });
}
