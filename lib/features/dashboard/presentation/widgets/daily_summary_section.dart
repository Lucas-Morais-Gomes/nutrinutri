import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/domain/user_profile.dart';
import 'package:nutrinutri/features/dashboard/presentation/dashboard_providers.dart';
import 'package:nutrinutri/features/dashboard/presentation/widgets/metric_ring.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';
import 'package:nutrinutri/l10n/metric_labels.dart';

class DailySummarySection extends ConsumerWidget {
  const DailySummarySection({super.key, required this.today});
  final DateTime today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryDataAsync = ref.watch(dailySummaryDataProvider(today));
    final l10n = AppLocalizations.of(context);

    return summaryDataAsync.when(
      data: (summaryData) {
        if (summaryData == null) {
          return Text(l10n.dashboardProfileNotFound);
        }
        return _buildContent(context, summaryData.profile, summaryData.summary);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Text(l10n.errorWithMessage(err.toString())),
    );
  }

  Widget _buildContent(
    BuildContext context,
    UserProfile profile,
    Map<String, double> summary,
  ) {
    final l10n = AppLocalizations.of(context);
    final consumed = summary[NutritionMetricType.calories.key] ?? 0;
    final burned = summary['caloriesBurned'] ?? 0.0;
    final goal = profile.goalFor(NutritionMetricType.calories);
    final effectiveGoal = goal + burned;
    final remaining = effectiveGoal - consumed;
    final isOver = remaining < 0;

    final progress = effectiveGoal <= 0
        ? 0.0
        : (consumed / effectiveGoal).clamp(0.0, 1.0);

    final statusColor = isOver ? Colors.redAccent : Colors.green;
    final secondaryColor = isOver
        ? Colors.red.withValues(alpha: 0.1)
        : Colors.grey[200]!;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.dashboardCaloriesToday,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      l10n.dashboardGoalKcal(effectiveGoal.round().toString()),
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    if (burned > 0)
                      Text(
                        l10n.dashboardBurned(burned.round().toString()),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.orange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const Gap(16),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MetricRing(
                    label: NutritionMetricType.caffeine.localizedLabel(l10n),
                    value: summary[NutritionMetricType.caffeine.key] ?? 0,
                    goal: profile.goalFor(NutritionMetricType.caffeine),
                    unit: NutritionMetricType.caffeine.unit,
                    color: NutritionMetricType.caffeine.color,
                  ),
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: Stack(
                      children: [
                        PieChart(
                          PieChartData(
                            sections: [
                              PieChartSectionData(
                                value: progress,
                                color: statusColor,
                                radius: 20,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: 1 - progress,
                                color: secondaryColor,
                                radius: 20,
                                showTitle: false,
                              ),
                            ],
                            startDegreeOffset: 270,
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                isOver
                                    ? remaining.abs().round().toString()
                                    : remaining.round().toString(),
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: isOver
                                      ? Colors.redAccent
                                      : Theme.of(
                                          context,
                                        ).textTheme.headlineMedium?.color,
                                ),
                              ),
                              Text(
                                isOver
                                    ? l10n.dashboardOver
                                    : l10n.dashboardLeft,
                                style: TextStyle(
                                  color: isOver
                                      ? Colors.redAccent
                                      : Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  MetricRing(
                    label: NutritionMetricType.water.localizedLabel(l10n),
                    value: summary[NutritionMetricType.water.key] ?? 0,
                    goal: profile.goalFor(NutritionMetricType.water),
                    unit: NutritionMetricType.water.unit,
                    color: NutritionMetricType.water.color,
                  ),
                ],
              ),
            ),
            const Gap(24),
            // Three rings per row (protein / carbs / fats), the remaining two
            // (fiber / sodium) wrap onto the next row. Each ring is sized to a
            // third of the available width so the arrangement holds at every
            // phone width instead of depending on a fixed ring size fitting.
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 16.0;
                final itemWidth = ((constraints.maxWidth - spacing * 2) / 3)
                    .floorToDouble();
                return Wrap(
                  spacing: spacing,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    MetricRing(
                      width: itemWidth,
                      label: NutritionMetricType.protein.localizedLabel(l10n),
                      value: summary[NutritionMetricType.protein.key] ?? 0,
                      goal: profile.goalFor(NutritionMetricType.protein),
                      unit: NutritionMetricType.protein.unit,
                      color: NutritionMetricType.protein.color,
                    ),
                    MetricRing(
                      width: itemWidth,
                      label: NutritionMetricType.carbs.localizedLabel(l10n),
                      value: summary[NutritionMetricType.carbs.key] ?? 0,
                      goal: profile.goalFor(NutritionMetricType.carbs),
                      unit: NutritionMetricType.carbs.unit,
                      color: NutritionMetricType.carbs.color,
                      subLabel: NutritionMetricType.sugars.localizedLabel(l10n),
                      subValue: summary[NutritionMetricType.sugars.key] ?? 0,
                      subGoal: profile.goalFor(NutritionMetricType.sugars),
                      subColor: NutritionMetricType.sugars.color,
                    ),
                    MetricRing(
                      width: itemWidth,
                      label: NutritionMetricType.fats.localizedLabel(l10n),
                      value: summary[NutritionMetricType.fats.key] ?? 0,
                      goal: profile.goalFor(NutritionMetricType.fats),
                      unit: NutritionMetricType.fats.unit,
                      color: NutritionMetricType.fats.color,
                      subLabel: l10n.dashboardSatFatsShort,
                      subValue:
                          summary[NutritionMetricType.saturatedFats.key] ?? 0,
                      subGoal: profile.goalFor(
                        NutritionMetricType.saturatedFats,
                      ),
                      subColor: NutritionMetricType.saturatedFats.color,
                    ),
                    MetricRing(
                      width: itemWidth,
                      label: NutritionMetricType.fiber.localizedLabel(l10n),
                      value: summary[NutritionMetricType.fiber.key] ?? 0,
                      goal: profile.goalFor(NutritionMetricType.fiber),
                      unit: NutritionMetricType.fiber.unit,
                      color: NutritionMetricType.fiber.color,
                    ),
                    MetricRing(
                      width: itemWidth,
                      label: NutritionMetricType.sodium.localizedLabel(l10n),
                      value: summary[NutritionMetricType.sodium.key] ?? 0,
                      goal: profile.goalFor(NutritionMetricType.sodium),
                      unit: NutritionMetricType.sodium.unit,
                      color: NutritionMetricType.sodium.color,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
