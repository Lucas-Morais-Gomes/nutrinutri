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
}
