import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrinutri/features/workouts/application/workout_plans_provider.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/presentation/widgets/workout_plan_card.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

class WorkoutListPage extends ConsumerWidget {
  const WorkoutListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final plans = ref.watch(workoutPlansProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.workoutsTitle)),
      body: plans.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('$error')),
        data: (records) => _WorkoutList(records: records),
      ),
    );
  }
}

class _WorkoutList extends ConsumerWidget {
  const _WorkoutList({required this.records});

  final List<WorkoutPlanRecord> records;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final today = DateTime.now().weekday;
    final category =
        ref.watch(workoutCategoryProvider).asData?.value ?? WorkoutCategory.gym;
    final visible = records
        .where((record) => record.plan.category == category)
        .toList();
    final sorted = visible
      ..sort((a, b) {
        final aToday = a.plan.weekdays.contains(today) ? 0 : 1;
        final bToday = b.plan.weekdays.contains(today) ? 0 : 1;
        if (aToday != bToday) return bToday - aToday;
        final aDay = a.plan.weekdays.isEmpty
            ? 8
            : a.plan.weekdays.reduce((x, y) => x < y ? x : y);
        final bDay = b.plan.weekdays.isEmpty
            ? 8
            : b.plan.weekdays.reduce((x, y) => x < y ? x : y);
        if (aDay != bDay) return aDay - bDay;
        return a.plan.title.compareTo(b.plan.title);
      });

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<WorkoutCategory>(
                    expandedInsets: EdgeInsets.zero,
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: WorkoutCategory.gym,
                        icon: const Icon(Icons.fitness_center),
                        label: Text(l10n.workoutsModeGym),
                      ),
                      ButtonSegment(
                        value: WorkoutCategory.calisthenics,
                        icon: const Icon(Icons.sports_gymnastics),
                        label: Text(l10n.workoutsModeCalisthenics),
                      ),
                    ],
                    selected: {category},
                    onSelectionChanged: (selection) {
                      if (selection.isEmpty) return;
                      ref
                          .read(workoutCategoryProvider.notifier)
                          .select(selection.first);
                    },
                  ),
                ),
                const Gap(16),
                if (sorted.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: Text(
                        l10n.workoutsEmpty,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                for (final record in sorted) ...[
                  WorkoutPlanCard(
                    record: record,
                    isToday: record.plan.weekdays.contains(today),
                    onStart: () => _start(context, ref, record),
                  ),
                  const Gap(16),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _start(
    BuildContext context,
    WidgetRef ref,
    WorkoutPlanRecord record,
  ) async {
    final sessions = ref.read(workoutSessionRepositoryProvider);
    final active = await sessions.active();
    if (!context.mounted) return;

    if (active != null && active.planId != record.plan.id) {
      final shouldResume = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(AppLocalizations.of(context).workoutsActiveTitle),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(AppLocalizations.of(context).workoutsDiscard),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(AppLocalizations.of(context).workoutsResume),
            ),
          ],
        ),
      );
      if (shouldResume == null) return;
      if (!shouldResume) {
        await sessions.abandon(active.id);
      }
      if (!context.mounted) return;
      final planId = shouldResume ? active.planId : record.plan.id;
      await context.push('/workout-session?plan=$planId');
      return;
    }

    await context.push('/workout-session?plan=${record.plan.id}');
  }
}
