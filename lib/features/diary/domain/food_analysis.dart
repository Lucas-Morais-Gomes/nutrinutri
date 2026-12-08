import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';

/// Nutrition resolved from one AI food reply: ingredient breakdown (when
/// available) and the totals that should be persisted.
class FoodAnalysisNutrition {
  const FoodAnalysisNutrition({
    required this.metrics,
    required this.ingredients,
  });

  final Map<NutritionMetricType, double> metrics;
  final List<IngredientEstimate> ingredients;
}

/// Uses the ingredient breakdown when the AI returned one that parses
/// completely; otherwise keeps the flat totals from the reply.
FoodAnalysisNutrition resolveFoodAnalysis(Map<String, dynamic> result) {
  final ingredients = parseIngredientEstimates(result['ingredients']);
  if (ingredients.isNotEmpty) {
    return FoodAnalysisNutrition(
      metrics: sumIngredientMetrics(ingredients),
      ingredients: ingredients,
    );
  }

  return FoodAnalysisNutrition(
    metrics: extractFoodMetrics(result),
    ingredients: const [],
  );
}

/// Reads the `metrics` object (or the flat top-level keys) into typed values.
Map<NutritionMetricType, double> extractFoodMetrics(
  Map<String, dynamic> result,
) {
  final rawMetrics = result['metrics'];
  final source = rawMetrics is Map ? rawMetrics : result;
  final metrics = IngredientEstimate.metricsFrom(source);
  metrics.putIfAbsent(NutritionMetricType.calories, () => 0);
  return metrics;
}
