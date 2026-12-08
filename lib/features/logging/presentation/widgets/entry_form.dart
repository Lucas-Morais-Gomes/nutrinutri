import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/utils/icon_utils.dart';
import 'package:nutrinutri/core/utils/met_values.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';
import 'package:nutrinutri/features/logging/presentation/widgets/icon_picker_button.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';
import 'package:nutrinutri/l10n/metric_labels.dart';

class EntryForm extends StatelessWidget {
  const EntryForm({
    super.key,
    required this.nameController,
    required this.metricControllers,
    this.durationController,
    required this.selectedIcon,
    required this.selectedDate,
    required this.selectedTime,
    required this.onIconChanged,
    required this.onPickDate,
    required this.onPickTime,
    this.isExercise = false,
    this.ingredientDrafts = const [],
  });
  final TextEditingController nameController;
  final Map<NutritionMetricType, TextEditingController> metricControllers;
  final TextEditingController? durationController;
  final String selectedIcon;
  final DateTime selectedDate;
  final TimeOfDay selectedTime;
  final void Function(String?) onIconChanged;
  final VoidCallback onPickDate;
  final VoidCallback onPickTime;
  final bool isExercise;
  final List<IngredientDraft> ingredientDrafts;

  TextEditingController _controllerFor(NutritionMetricType metric) {
    return metricControllers[metric]!;
  }

  Widget _buildDateTimeButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
  }) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }

  Widget _buildNumericField({
    required TextEditingController controller,
    required String labelText,
    bool allowDecimal = true,
  }) {
    return TextField(
      controller: controller,
      keyboardType: allowDecimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildMetricField(
    AppLocalizations l10n,
    NutritionMetricType metric,
    double width,
  ) {
    return SizedBox(
      width: width,
      child: _buildNumericField(
        controller: _controllerFor(metric),
        labelText: '${metric.localizedLabel(l10n)} (${metric.unit})',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final nonCalorieMetrics = NutritionMetricType.values
        .where((metric) => metric != NutritionMetricType.calories)
        .toList(growable: false);

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final twoColumns = constraints.maxWidth >= 320;
        final fieldWidth = twoColumns
            ? (constraints.maxWidth - spacing) / 2 - 0.5
            : constraints.maxWidth;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.loggingEntryDetails,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Gap(16),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IconPickerButton(
                    selectedIcon: selectedIcon,
                    onIconChanged: onIconChanged,
                    availableIcons: isExercise
                        ? IconUtils.availableExerciseIcons
                        : IconUtils.availableFoodIcons,
                  ),
                  const Gap(16),
                  Expanded(
                    child: TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: isExercise
                            ? l10n.loggingExerciseName
                            : l10n.loggingFoodName,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (isExercise) ...[
              const Gap(8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: MetValues.commonExercises.keys.map((name) {
                  return ActionChip(
                    label: Text(name),
                    onPressed: () {
                      nameController.text = name;
                      onIconChanged(
                        IconUtils.exerciseNameMap[name] ?? 'sports',
                      );
                    },
                  );
                }).toList(),
              ),
            ],
            const Gap(16),

            Row(
              children: [
                _buildDateTimeButton(
                  onPressed: onPickDate,
                  icon: Icons.calendar_today,
                  label: DateFormat('yyyy-MM-dd').format(selectedDate),
                ),
                const Gap(16),
                _buildDateTimeButton(
                  onPressed: onPickTime,
                  icon: Icons.access_time,
                  label: selectedTime.format(context),
                ),
              ],
            ),
            if (!isExercise && ingredientDrafts.isNotEmpty) ...[
              const Gap(16),
              Text(
                l10n.loggingIngredients,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(8),
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final draft in ingredientDrafts)
                    SizedBox(
                      width: fieldWidth,
                      child: _buildNumericField(
                        controller: draft.gramsController,
                        labelText: l10n.loggingIngredientGrams(draft.name),
                      ),
                    ),
                ],
              ),
            ],
            const Gap(16),
            if (isExercise)
              Row(
                children: [
                  Expanded(
                    child: _buildNumericField(
                      controller: _controllerFor(NutritionMetricType.calories),
                      labelText: l10n.loggingCaloriesBurned,
                    ),
                  ),
                  if (durationController != null) ...[
                    const Gap(16),
                    Expanded(
                      child: _buildNumericField(
                        controller: durationController!,
                        labelText: l10n.loggingDurationMin,
                        allowDecimal: false,
                      ),
                    ),
                  ],
                ],
              )
            else
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  SizedBox(
                    width: fieldWidth,
                    child: _buildNumericField(
                      controller: _controllerFor(NutritionMetricType.calories),
                      labelText: l10n.loggingCalories,
                    ),
                  ),
                  for (final metric in nonCalorieMetrics)
                    _buildMetricField(l10n, metric, fieldWidth),
                ],
              ),
          ],
        );
      },
    );
  }
}
