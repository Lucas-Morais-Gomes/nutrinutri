import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Localized display names for nutrition metrics. The metric keys and units
/// stay stable (they are stored in the database and sent to the AI); only the
/// human-facing label changes with the UI language.
extension NutritionMetricLocalization on NutritionMetricType {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case NutritionMetricType.calories:
        return l10n.metricCalories;
      case NutritionMetricType.carbs:
        return l10n.metricCarbs;
      case NutritionMetricType.sugars:
        return l10n.metricSugars;
      case NutritionMetricType.fats:
        return l10n.metricFats;
      case NutritionMetricType.saturatedFats:
        return l10n.metricSaturatedFats;
      case NutritionMetricType.protein:
        return l10n.metricProtein;
      case NutritionMetricType.fiber:
        return l10n.metricFiber;
      case NutritionMetricType.sodium:
        return l10n.metricSodium;
      case NutritionMetricType.caffeine:
        return l10n.metricCaffeine;
      case NutritionMetricType.water:
        return l10n.metricWater;
    }
  }
}
