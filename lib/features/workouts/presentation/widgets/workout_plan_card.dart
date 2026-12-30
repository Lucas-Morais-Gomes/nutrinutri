import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

const _weekdayLabelsPt = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
const _weekdayLabelsEn = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

IconData muscleIcon(String? group) {
  switch (group) {
    case 'peito':
      return Icons.accessibility_new;
    case 'costas':
      return Icons.airline_seat_recline_extra;
    case 'pernas':
    case 'panturrilha':
      return Icons.directions_walk;
    case 'ombros':
      return Icons.sports_gymnastics;
    case 'biceps':
    case 'triceps':
      return Icons.fitness_center;
    case 'abdomen':
      return Icons.self_improvement;
    default:
      return Icons.fitness_center;
  }
}

class WorkoutPlanCard extends StatelessWidget {
  const WorkoutPlanCard({
    super.key,
    required this.record,
    required this.onStart,
    required this.isToday,
  });

  final WorkoutPlanRecord record;
  final VoidCallback onStart;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final plan = record.plan;
    final labels = l10n.localeName.startsWith('pt')
        ? _weekdayLabelsPt
        : _weekdayLabelsEn;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isToday ? colors.primary : colors.outlineVariant,
          width: isToday ? 2 : 1,
        ),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  plan.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
              ),
              if (isToday)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.workoutsToday,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          if (plan.instructor != null) ...[
            const Gap(4),
            Text(
              plan.instructor!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          const Gap(12),
          Row(
            children: [
              for (var day = 1; day <= 7; day++)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: _WeekdayDot(
                    label: labels[day - 1],
                    selected: plan.weekdays.contains(day),
                  ),
                ),
              const Spacer(),
              Text(
                formatLastDone(context, record),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const Gap(16),
          for (final exercise in plan.exercises.take(4))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      muscleIcon(exercise.muscleGroup),
                      size: 20,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exercise.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '${exercise.sets.length} × ${_setLabel(exercise.sets)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          if (plan.exercises.length > 4)
            Text(
              '+${plan.exercises.length - 4}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          const Gap(8),
          Row(
            children: [
              Text(
                plan.exercises.isEmpty
                    ? l10n.workoutsFreeSession
                    : l10n.workoutsExerciseCount(plan.exercises.length),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          if (plan.focus != null) ...[
            const Gap(10),
            Text(
              plan.focus!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (plan.cardio != null) ...[
            const Gap(6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.directions_run, size: 16, color: colors.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    plan.cardio!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const Gap(16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.workoutsStart),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _setLabel(List<WorkoutSetPrescription> sets) {
    if (sets.isEmpty) return '0';
    final set = sets.first;
    if (set.isTimeBased) return '${set.durationSeconds} s';
    return '${set.reps}';
  }

  static String formatLastDone(BuildContext context, WorkoutPlanRecord record) {
    final l10n = AppLocalizations.of(context);
    final last = record.lastFinishedAt;
    if (last == null) return l10n.workoutsNeverDone;
    final date = DateFormat.yMd(l10n.localeName).format(last);
    return l10n.workoutsLastDone(date);
  }
}

class _WeekdayDot extends StatelessWidget {
  const _WeekdayDot({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? colors.primary : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? colors.primary : colors.outlineVariant,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: selected ? colors.onPrimary : colors.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
