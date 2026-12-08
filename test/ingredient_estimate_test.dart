import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';

void main() {
  group('IngredientEstimate.scaledTo', () {
    test('escala todos os nutrientes proporcionalmente', () {
      final base = IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.carbs: 28,
          NutritionMetricType.protein: 2.7,
        },
      );

      final scaled = base.scaledTo(150);

      expect(scaled.grams, 150);
      expect(
        scaled.metrics[NutritionMetricType.calories]!,
        closeTo(195, 0.001),
      );
      expect(scaled.metrics[NutritionMetricType.carbs]!, closeTo(42, 0.001));
      expect(
        scaled.metrics[NutritionMetricType.protein]!,
        closeTo(4.05, 0.001),
      );
    });

    test('gramas zero zeram os nutrientes', () {
      final base = IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      );

      final scaled = base.scaledTo(0);

      expect(scaled.metrics[NutritionMetricType.calories], 0);
    });
  });

  group('parseIngredientEstimates', () {
    test('lê ingredientes com metrics aninhadas e vírgula decimal', () {
      final parsed = parseIngredientEstimates([
        {
          'name': 'Arroz',
          'grams': '120,0',
          'metrics': {'calories': '156,0', 'protein': '3,2'},
        },
      ]);

      expect(parsed, hasLength(1));
      expect(parsed.single.name, 'Arroz');
      expect(parsed.single.grams, 120);
      expect(parsed.single.metrics[NutritionMetricType.calories], 156);
      expect(parsed.single.metrics[NutritionMetricType.protein], 3.2);
    });

    test('descarta a lista inteira quando um item é inválido', () {
      final parsed = parseIngredientEstimates([
        {
          'name': 'Arroz',
          'grams': 120,
          'metrics': {'calories': 156},
        },
        {'name': '', 'grams': 0, 'metrics': <String, dynamic>{}},
      ]);

      expect(parsed, isEmpty);
    });

    test('retorna vazio para lista ausente ou vazia', () {
      expect(parseIngredientEstimates(null), isEmpty);
      expect(parseIngredientEstimates(const []), isEmpty);
    });
  });

  group('encodeIngredients/decodeIngredients', () {
    test('faz round-trip de nome, gramas e nutrientes', () {
      final original = [
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {
            NutritionMetricType.calories: 90,
            NutritionMetricType.protein: 5,
          },
        ),
      ];

      final decoded = decodeIngredients(encodeIngredients(original));

      expect(decoded, hasLength(1));
      expect(decoded.single.name, 'Feijão');
      expect(decoded.single.grams, 80);
      expect(decoded.single.metrics[NutritionMetricType.protein], 5);
    });

    test('retorna vazio para nulo, vazio ou JSON inválido', () {
      expect(decodeIngredients(null), isEmpty);
      expect(decodeIngredients(''), isEmpty);
      expect(decodeIngredients('não é json'), isEmpty);
    });

    test('pula item persistido com gramas zero sem perder os demais', () {
      final raw = encodeIngredients([
        IngredientEstimate(
          name: 'Arroz',
          grams: 0,
          metrics: const {NutritionMetricType.calories: 0},
        ),
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {NutritionMetricType.calories: 90},
        ),
      ]);

      final decoded = decodeIngredients(raw);

      expect(decoded, hasLength(1));
      expect(decoded.single.name, 'Feijão');
    });
  });

  test('sumIngredientMetrics soma tudo e garante calories', () {
    final total = sumIngredientMetrics([
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.protein: 2.7,
        },
      ),
      IngredientEstimate(
        name: 'Feijão',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 90,
          NutritionMetricType.protein: 5,
        },
      ),
    ]);

    expect(total[NutritionMetricType.calories], 220);
    expect(total[NutritionMetricType.protein], closeTo(7.7, 0.001));
    expect(total.containsKey(NutritionMetricType.calories), isTrue);
  });
}
