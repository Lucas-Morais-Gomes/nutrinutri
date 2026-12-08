import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';

void main() {
  test('editar a grama recalcula o total proporcional', () {
    final arroz = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.protein: 2.7,
        },
      ),
    );
    final feijao = IngredientDraft(
      IngredientEstimate(
        name: 'Feijão',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 90,
          NutritionMetricType.protein: 5,
        },
      ),
    );

    arroz.gramsController.text = '150';
    final totals = totalsForDrafts([arroz, feijao]);

    expect(totals[NutritionMetricType.calories], 285);
    expect(totals[NutritionMetricType.protein], closeTo(9.05, 0.001));

    arroz.dispose();
    feijao.dispose();
  });

  test('aceita vírgula e detecta campo vazio', () {
    final draft = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      ),
    );

    draft.gramsController.text = '120,5';
    expect(draft.parsedGrams, 120.5);

    draft.gramsController.text = '';
    expect(draft.parsedGrams, isNull);

    draft.dispose();
  });

  test('campo vazio volta a usar a grama original', () {
    final draft = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      ),
    );

    draft.gramsController.text = '';
    final totals = totalsForDrafts([draft]);

    expect(totals[NutritionMetricType.calories], 130);

    draft.dispose();
  });

  test('grama zero zera o ingrediente', () {
    final draft = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      ),
    );

    draft.gramsController.text = '0';
    final totals = totalsForDrafts([draft]);

    expect(draft.parsedGrams, 0);
    expect(totals[NutritionMetricType.calories], 0);

    draft.dispose();
  });

  test('rejeita valores não finitos', () {
    final draft = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      ),
    );

    draft.gramsController.text = 'NaN';
    expect(draft.parsedGrams, isNull);
    draft.gramsController.text = 'Infinity';
    expect(draft.parsedGrams, isNull);

    draft.dispose();
  });
}
