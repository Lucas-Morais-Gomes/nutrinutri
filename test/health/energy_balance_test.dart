import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/health/domain/energy_balance.dart';

void main() {
  final day = DateTime(2026, 12, 30);

  test('sem dado do relógio usa o gasto manual', () {
    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: null), 400);
  });

  test('relógio sem calorias ativas usa o gasto manual', () {
    final watch = DailyHealthData(day: day, steps: 5000);

    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: watch), 400);
  });

  test('calorias ativas do relógio maiores que o manual prevalecem', () {
    final watch = DailyHealthData(day: day, activeCalories: 550);

    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: watch), 550);
  });

  test('treino manual maior que as calorias ativas prevalece', () {
    final watch = DailyHealthData(day: day, activeCalories: 200);

    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: watch), 400);
  });

  test('nunca soma manual e relógio', () {
    final watch = DailyHealthData(day: day, activeCalories: 550);

    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: watch), 550);
  });

  test('deriva calorias ativas de total - basal quando ausentes', () {
    final watch = DailyHealthData(
      day: day,
      basalCalories: 1700,
      totalCalories: 2200,
    );

    expect(effectiveCaloriesBurned(manualBurned: 400, watchData: watch), 500);
  });

  test('manual zero com relógio usa as calorias ativas', () {
    final watch = DailyHealthData(day: day, activeCalories: 250);

    expect(effectiveCaloriesBurned(manualBurned: 0, watchData: watch), 250);
  });
}
