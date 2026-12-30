import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

void main() {
  final day = DateTime(2026, 12, 30);

  test('normalized deriva calorias ativas de total - basal', () {
    final data = DailyHealthData(
      day: day,
      basalCalories: 1600,
      totalCalories: 2100,
    );

    final normalized = data.normalized();

    expect(normalized.activeCalories, 500);
    expect(normalized.basalCalories, 1600);
    expect(normalized.totalCalories, 2100);
  });

  test('normalized nunca deixa calorias ativas negativas', () {
    final data = DailyHealthData(
      day: day,
      basalCalories: 1800,
      totalCalories: 1700,
    );

    expect(data.normalized().activeCalories, 0);
  });

  test('normalized deriva total de basal + ativas', () {
    final data = DailyHealthData(
      day: day,
      activeCalories: 420,
      basalCalories: 1500,
    );

    expect(data.normalized().totalCalories, 1920);
  });

  test('normalized preserva total ausente quando falta basal', () {
    final data = DailyHealthData(day: day, activeCalories: 420);

    expect(data.normalized().totalCalories, isNull);
    expect(data.normalized().activeCalories, 420);
  });

  test('effectiveActiveCalories deriva de total - basal sem active', () {
    final data = DailyHealthData(
      day: day,
      basalCalories: 1700,
      totalCalories: 2200,
    );

    expect(data.effectiveActiveCalories, 500);
  });

  test('effectiveActiveCalories usa o valor direto quando presente', () {
    final data = DailyHealthData(
      day: day,
      activeCalories: 300,
      basalCalories: 1700,
      totalCalories: 2200,
    );

    expect(data.effectiveActiveCalories, 300);
  });

  test('effectiveActiveCalories é nulo sem dados suficientes', () {
    expect(DailyHealthData(day: day, basalCalories: 1700).effectiveActiveCalories, isNull);
    expect(DailyHealthData(day: day, steps: 100).effectiveActiveCalories, isNull);
  });

  test('hasAnyData só é verdadeiro com ao menos uma métrica', () {
    expect(DailyHealthData(day: day).hasAnyData, isFalse);
    expect(DailyHealthData(day: day, steps: 0).hasAnyData, isTrue);
    expect(DailyHealthData(day: day, sleepMinutes: 0).hasAnyData, isTrue);
  });

  test('healthDayId formata o dia local com zeros à esquerda', () {
    expect(healthDay(DateTime(2026, 3, 5, 23, 59)), DateTime(2026, 3, 5));
    expect(healthDayId(DateTime(2026, 3, 5, 23, 59)), '2026-03-05');
  });
}
