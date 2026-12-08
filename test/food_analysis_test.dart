import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/food_analysis.dart';

void main() {
  test('usa a soma dos ingredientes válidos, ignorando o total da IA', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 999.0},
      'ingredients': [
        {
          'name': 'Arroz',
          'grams': 100,
          'metrics': {'calories': 130, 'protein': 2.7},
        },
        {
          'name': 'Feijão',
          'grams': 80,
          'metrics': {'calories': 90, 'protein': 5},
        },
      ],
    });

    expect(analysis.ingredients, hasLength(2));
    expect(analysis.metrics[NutritionMetricType.calories], 220);
    expect(analysis.metrics[NutritionMetricType.protein], closeTo(7.7, 0.001));
  });

  test('cai para os totais quando ingredients está ausente', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 400.0, 'protein': 30.0},
    });

    expect(analysis.ingredients, isEmpty);
    expect(analysis.metrics[NutritionMetricType.calories], 400);
    expect(analysis.metrics[NutritionMetricType.protein], 30);
  });

  test('cai para os totais quando um ingrediente não traz calorias', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 400.0},
      'ingredients': [
        {
          'name': 'Arroz',
          'grams': 100,
          'metrics': {'calories': 130, 'protein': 2.7},
        },
        {
          'name': 'Feijão',
          'grams': 80,
          'metrics': {'protein': 5},
        },
      ],
    });

    expect(analysis.ingredients, isEmpty);
    expect(analysis.metrics[NutritionMetricType.calories], 400);
  });

  test('cai para os totais quando algum ingrediente é inválido', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 400.0},
      'ingredients': [
        {
          'name': 'Arroz',
          'grams': 100,
          'metrics': {'calories': 130},
        },
        {'name': '', 'grams': 0, 'metrics': <String, dynamic>{}},
      ],
    });

    expect(analysis.ingredients, isEmpty);
    expect(analysis.metrics[NutritionMetricType.calories], 400);
  });
}
