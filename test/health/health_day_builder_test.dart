import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:nutrinutri/features/health/data/health_day_builder.dart';

HealthDataPoint point(
  HealthDataType type,
  num value,
  DateTime from,
  DateTime to,
) {
  return HealthDataPoint(
    uuid: '${type.name}-$from-$to',
    value: NumericHealthValue(numericValue: value),
    type: type,
    unit: HealthDataUnit.KILOCALORIE,
    dateFrom: from,
    dateTo: to,
    sourcePlatform: HealthPlatformType.googleHealthConnect,
    sourceDeviceId: 'dev',
    sourceId: 'src',
    sourceName: 'com.huami.watch.hmwatchmanager',
  );
}

void main() {
  final day1 = DateTime(2026, 12, 29);
  final day2 = DateTime(2026, 12, 30);
  final day3 = DateTime(2026, 12, 31);

  test('soma intervalos por dia e calcula FC média ponderada', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day2,
      intervalPoints: [
        point(HealthDataType.STEPS, 1000, day1, day1.add(const Duration(hours: 12))),
        point(HealthDataType.STEPS, 500, day1.add(const Duration(hours: 12)), day2),
        point(HealthDataType.ACTIVE_ENERGY_BURNED, 200, day1, day1.add(const Duration(hours: 12))),
        point(HealthDataType.ACTIVE_ENERGY_BURNED, 50, day1.add(const Duration(hours: 12)), day2),
        point(HealthDataType.TOTAL_CALORIES_BURNED, 2000, day1, day2),
        point(HealthDataType.HEART_RATE, 70, day1, day1.add(const Duration(hours: 12))),
        point(HealthDataType.HEART_RATE, 80, day1.add(const Duration(hours: 12)), day2),
      ],
      basalPoints: const [],
      restingHeartRatePoints: const [],
      sleepPoints: const [],
    );

    expect(days, hasLength(1));
    final d = days.single;
    expect(d.day, day1);
    expect(d.steps, 1500);
    expect(d.activeCalories, 250);
    expect(d.totalCalories, 2000);
    expect(d.avgHeartRate, 75);
  });

  test('basais somam pelo dia de início e FC de repouso usa o último registro', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day2,
      intervalPoints: const [],
      basalPoints: [
        point(HealthDataType.BASAL_ENERGY_BURNED, 800, day1, day1.add(const Duration(hours: 12))),
        point(HealthDataType.BASAL_ENERGY_BURNED, 900, day1.add(const Duration(hours: 12)), day2),
        point(HealthDataType.BASAL_ENERGY_BURNED, 1500, day2, day3),
      ],
      restingHeartRatePoints: [
        point(HealthDataType.RESTING_HEART_RATE, 60, day1.add(const Duration(hours: 8)), day1.add(const Duration(hours: 8))),
        point(HealthDataType.RESTING_HEART_RATE, 55, day1.add(const Duration(hours: 22)), day1.add(const Duration(hours: 22))),
        point(HealthDataType.RESTING_HEART_RATE, 57, day2.add(const Duration(hours: 7)), day2.add(const Duration(hours: 7))),
      ],
      sleepPoints: const [],
    );

    expect(days, hasLength(2));
    expect(days[0].basalCalories, 1700);
    expect(days[0].restingHeartRate, 55);
    expect(days[1].basalCalories, 1500);
    expect(days[1].restingHeartRate, 57);
  });

  test('sono da sessão é creditado no dia em que a pessoa acordou sem contar acordado', () {
    final sessionStart = day1.add(const Duration(hours: 23));
    final sessionEnd = day2.add(const Duration(hours: 7));
    final days = buildHealthDays(
      startDay: day1,
      endDay: day2,
      intervalPoints: const [],
      basalPoints: const [],
      restingHeartRatePoints: const [],
      sleepPoints: [
        point(HealthDataType.SLEEP_SESSION, 480, sessionStart, sessionEnd),
        point(HealthDataType.SLEEP_LIGHT, 240, sessionStart, day2.add(const Duration(hours: 3))),
        point(HealthDataType.SLEEP_DEEP, 120, day2.add(const Duration(hours: 3)), day2.add(const Duration(hours: 5))),
        point(HealthDataType.SLEEP_REM, 90, day2.add(const Duration(hours: 5)), day2.add(const Duration(hours: 6, minutes: 30))),
        point(HealthDataType.SLEEP_AWAKE, 30, day2.add(const Duration(hours: 6, minutes: 30)), sessionEnd),
      ],
    );

    expect(days, hasLength(1));
    expect(days.single.day, day2);
    expect(days.single.sleepMinutes, 450);
  });

  test('estágios sem sessão caem no dia em que terminaram', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day2,
      intervalPoints: const [],
      basalPoints: const [],
      restingHeartRatePoints: const [],
      sleepPoints: [
        point(
          HealthDataType.SLEEP_LIGHT,
          90,
          day1.add(const Duration(hours: 23)),
          day2.add(const Duration(minutes: 30)),
        ),
        point(
          HealthDataType.SLEEP_DEEP,
          60,
          day2.add(const Duration(hours: 6)),
          day2.add(const Duration(hours: 7)),
        ),
      ],
    );

    expect(days, hasLength(1));
    expect(days.single.day, day2);
    expect(days.single.sleepMinutes, 150);
  });

  test('aplica normalização de calorias e ignora pontos fora do intervalo', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day1,
      intervalPoints: [
        point(
          HealthDataType.TOTAL_CALORIES_BURNED,
          2100,
          day1,
          day1.add(const Duration(hours: 23)),
        ),
        point(
          HealthDataType.ACTIVE_ENERGY_BURNED,
          999,
          day2,
          day2.add(const Duration(hours: 23)),
        ),
      ],
      basalPoints: [
        point(
          HealthDataType.BASAL_ENERGY_BURNED,
          1600,
          day1,
          day1.add(const Duration(hours: 23)),
        ),
      ],
      restingHeartRatePoints: const [],
      sleepPoints: const [],
    );

    expect(days, hasLength(1));
    expect(days.single.day, day1);
    expect(days.single.activeCalories, 500);
    expect(days.single.totalCalories, 2100);
    expect(days.single.steps, isNull);
  });

  test('deriva total de basal + ativas quando total ausente', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day1,
      intervalPoints: [
        point(
          HealthDataType.ACTIVE_ENERGY_BURNED,
          300,
          day1,
          day1.add(const Duration(hours: 23)),
        ),
      ],
      basalPoints: [
        point(
          HealthDataType.BASAL_ENERGY_BURNED,
          1400,
          day1,
          day1.add(const Duration(hours: 23)),
        ),
      ],
      restingHeartRatePoints: const [],
      sleepPoints: const [],
    );

    expect(days.single.activeCalories, 300);
    expect(days.single.totalCalories, 1700);
    expect(days.single.effectiveActiveCalories, 300);
  });

  test('retorna lista vazia quando não há nenhum dado', () {
    final days = buildHealthDays(
      startDay: day1,
      endDay: day2,
      intervalPoints: const [],
      basalPoints: const [],
      restingHeartRatePoints: const [],
      sleepPoints: const [],
    );

    expect(days, isEmpty);
  });
}
