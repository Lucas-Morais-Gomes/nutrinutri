import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/presentation/widgets/workout_plan_card.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

class ActiveWorkoutPage extends ConsumerStatefulWidget {
  const ActiveWorkoutPage({super.key, required this.planId});

  final String planId;

  @override
  ConsumerState<ActiveWorkoutPage> createState() => _ActiveWorkoutPageState();
}

class _ActiveWorkoutPageState extends ConsumerState<ActiveWorkoutPage> {
  Timer? _timer;
  bool _hadRest = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    final controller = ref.read(workoutSessionControllerProvider.notifier);
    final before = ref.read(workoutSessionControllerProvider).restEndsAt;
    controller.tick(ref.read(clockProvider).now());
    final resting = ref.read(workoutSessionControllerProvider).restEndsAt;

    // Aviso local quando o descanso termina com o app aberto. A notificação
    // agendada cobre o caso do app em segundo plano; se o aparelho bloquear
    // notificações, este aqui garante vibração e som.
    if (before != null && resting == null && _hadRest) {
      HapticFeedback.heavyImpact();
      SystemSound.play(SystemSoundType.alert);
      _hadRest = false;
    }
    _hadRest = resting != null;
  }

  Future<void> _load() async {
    await ref
        .read(workoutSessionControllerProvider.notifier)
        .load(widget.planId);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(workoutSessionControllerProvider);

    if (!state.isReady) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final plan = state.plan!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.workoutsActiveTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: _confirmAbandon,
        ),
      ),
      body: Column(
        children: [
          _TimerHeader(elapsed: state.elapsed),
          if (state.restEndsAt != null)
            _RestBanner(
              remaining: state.restRemaining,
              totalSeconds: state.restTotalSeconds,
              onSkip: () => unawaited(
                ref.read(workoutSessionControllerProvider.notifier).skipRest(),
              ),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                if (plan.exercises.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      l10n.workoutsFreeSession,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                for (final exercise in plan.exercises)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ExerciseCard(exercise: exercise, state: state),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: FilledButton.icon(
          onPressed: _finish,
          icon: const Icon(Icons.flag_rounded),
          label: Text(l10n.workoutsFinish),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmAbandon() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.workoutsAbandon),
        content: Text(l10n.workoutsAbandonConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.workoutsAbandon),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    await ref.read(workoutSessionControllerProvider.notifier).abandon();
    if (mounted) context.pop();
  }

  Future<void> _finish() async {
    final controller = ref.read(workoutSessionControllerProvider.notifier);
    final profile = await ref.read(settingsServiceProvider).getUserProfile();
    final weight = profile?.weightKg ?? 70;
    if (!mounted) return;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _FinishSheet(
        elapsed: controller.elapsed,
        doneSets: ref.read(workoutSessionControllerProvider).records.length,
        totalSets: ref
            .read(workoutSessionControllerProvider)
            .plan!
            .exercises
            .fold<int>(0, (sum, exercise) => sum + exercise.sets.length),
        calories: controller.estimateCalories(weight),
      ),
    );
    if (confirmed != true || !mounted) return;

    await controller.finish(weightKg: weight);
    if (mounted) context.go('/workouts');
  }
}

String formatDuration(Duration duration) {
  final hours = duration.inHours.toString().padLeft(2, '0');
  final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
  final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
  return '$hours:$minutes:$seconds';
}

class _TimerHeader extends StatelessWidget {
  const _TimerHeader({required this.elapsed});

  final Duration elapsed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      color: colors.surfaceContainerHighest,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Column(
        children: [
          Text(
            formatDuration(elapsed),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: colors.primary,
            ),
          ),
          Text(
            l10n.workoutsElapsed,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _RestBanner extends StatelessWidget {
  const _RestBanner({
    required this.remaining,
    required this.totalSeconds,
    required this.onSkip,
  });

  final Duration remaining;
  final int totalSeconds;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final seconds = math.max(0, remaining.inSeconds);
    final progress = totalSeconds <= 0
        ? 0.0
        : (seconds / totalSeconds).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      color: colors.primaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 5,
              backgroundColor: colors.primary.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.workoutsRest,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                Text(
                  '$seconds s',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
          TextButton(onPressed: onSkip, child: Text(l10n.workoutsSkipRest)),
        ],
      ),
    );
  }
}

class _ExerciseCard extends ConsumerWidget {
  const _ExerciseCard({required this.exercise, required this.state});

  final WorkoutExercise exercise;
  final WorkoutSessionState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final done = state.doneSets(exercise.id);
    final total = exercise.sets.length;
    final progress = total == 0 ? 0.0 : done / total;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                key: ValueKey('exercise-media-${exercise.id}'),
                onTap: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => _ExerciseMediaSheet(exercise: exercise),
                ),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _ExerciseThumbnail(exercise: exercise),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      l10n.workoutsSetDone('$done', '$total'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 4,
                  backgroundColor: colors.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          const Gap(8),
          for (var position = 0; position < exercise.sets.length; position++)
            _SetRow(
              exercise: exercise,
              position: position,
              done: state.isSetDone(exercise.id, position),
            ),
          if (done < total)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => unawaited(
                  ref
                      .read(workoutSessionControllerProvider.notifier)
                      .completeExercise(exercise.id),
                ),
                icon: const Icon(Icons.done_all, size: 18),
                label: Text(l10n.workoutsCompleteAll),
              ),
            ),
        ],
      ),
    );
  }
}

class _ExerciseThumbnail extends StatelessWidget {
  const _ExerciseThumbnail({required this.exercise});

  final WorkoutExercise exercise;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final asset = exercise.previewAsset ?? exercise.photoAsset;
    if (asset != null) {
      return Image.asset(
        asset,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        errorBuilder: (_, _, _) => _icon(colors),
      );
    }
    return _icon(colors);
  }

  Widget _icon(ColorScheme colors) {
    return Icon(
      muscleIcon(exercise.muscleGroup),
      color: colors.primary,
      size: 28,
    );
  }
}

/// Larger animated preview of the exercise, opened from the thumbnail.
class _ExerciseMediaSheet extends StatelessWidget {
  const _ExerciseMediaSheet({required this.exercise});

  final WorkoutExercise exercise;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final asset = exercise.previewAsset ?? exercise.photoAsset;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exercise.name,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(4),
              Text(
                l10n.workoutsSetsCount(exercise.sets.length),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const Gap(16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 320),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: asset == null
                        ? Container(
                            color: colors.surfaceContainerHighest,
                            child: Icon(
                              muscleIcon(exercise.muscleGroup),
                              size: 64,
                              color: colors.primary,
                            ),
                          )
                        : Image.asset(
                            asset,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: colors.surfaceContainerHighest,
                              child: Icon(
                                muscleIcon(exercise.muscleGroup),
                                size: 64,
                                color: colors.primary,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
              if (exercise.notes != null) ...[
                const Gap(12),
                Text(
                  exercise.notes!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
              const Gap(16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SetRow extends ConsumerWidget {
  const _SetRow({
    required this.exercise,
    required this.position,
    required this.done,
  });

  final WorkoutExercise exercise;
  final int position;
  final bool done;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final set = exercise.sets[position];
    final label = set.isTimeBased
        ? '${set.durationSeconds} s'
        : '${set.effectiveReps} × ${set.effectiveWeightKg.toStringAsFixed(set.effectiveWeightKg.truncateToDouble() == set.effectiveWeightKg ? 0 : 1)} kg';

    return InkWell(
      key: ValueKey('set-row-${exercise.id}-$position'),
      borderRadius: BorderRadius.circular(12),
      onTap: () => _edit(context, ref),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${position + 1}',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  decoration: done ? TextDecoration.lineThrough : null,
                  color: done ? colors.onSurfaceVariant : null,
                ),
              ),
            ),
            if (exercise.restSeconds != null)
              Text(
                '${exercise.restSeconds}s',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            IconButton(
              key: ValueKey('set-check-${exercise.id}-$position'),
              onPressed: () {
                final controller = ref.read(
                  workoutSessionControllerProvider.notifier,
                );
                if (done) {
                  unawaited(controller.uncheckSet(exercise.id, position));
                } else {
                  unawaited(controller.checkSet(exercise.id, position));
                }
              },
              icon: Icon(
                done ? Icons.check_circle : Icons.radio_button_unchecked,
                color: done ? colors.primary : colors.onSurfaceVariant,
              ),
              tooltip: l10n.workoutsEditSet,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    final result = await showModalBottomSheet<_SetEditResult>(
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          _EditSetSheet(exercise: exercise, position: position),
    );
    if (result == null) return;
    await ref
        .read(workoutSessionControllerProvider.notifier)
        .updateSetValues(
          exercise.id,
          position,
          reps: result.reps,
          kg: result.kg,
          durationSeconds: result.durationSeconds,
          applyToAll: result.applyToAll,
        );
  }
}

class _SetEditResult {
  const _SetEditResult({
    required this.reps,
    required this.kg,
    required this.durationSeconds,
    required this.applyToAll,
  });

  final int reps;
  final double kg;
  final int? durationSeconds;
  final bool applyToAll;
}

class _EditSetSheet extends StatefulWidget {
  const _EditSetSheet({required this.exercise, required this.position});

  final WorkoutExercise exercise;
  final int position;

  @override
  State<_EditSetSheet> createState() => _EditSetSheetState();
}

class _EditSetSheetState extends State<_EditSetSheet> {
  late final TextEditingController _reps;
  late final TextEditingController _weight;
  late bool _applyToAll = false;

  WorkoutSetPrescription get _set => widget.exercise.sets[widget.position];

  @override
  void initState() {
    super.initState();
    _reps = TextEditingController(
      text: _set.isTimeBased
          ? '${_set.durationSeconds}'
          : '${_set.effectiveReps}',
    );
    _weight = TextEditingController(
      text: _set.effectiveWeightKg.toStringAsFixed(
        _set.effectiveWeightKg.truncateToDouble() == _set.effectiveWeightKg
            ? 0
            : 1,
      ),
    );
  }

  @override
  void dispose() {
    _reps.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Teclado aberto cobre os botões; sem teclado, quem cobre é a barra de
    // navegação do sistema. Reservamos sempre o maior dos dois.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final systemBar = MediaQuery.paddingOf(context).bottom;
    final bottom = (keyboard > systemBar ? keyboard : systemBar) + 20;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.workoutsEditSet,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Gap(4),
          Text(
            '${widget.exercise.name} · ${l10n.workoutsSet('${widget.position + 1}')}',
          ),
          const Gap(16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const ValueKey('set-reps'),
                  controller: _reps,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: _set.isTimeBased
                        ? l10n.workoutsSeconds
                        : l10n.workoutsReps,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  key: const ValueKey('set-weight'),
                  controller: _weight,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: l10n.workoutsWeight,
                  ),
                ),
              ),
            ],
          ),
          const Gap(8),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _applyToAll,
            onChanged: (value) => setState(() => _applyToAll = value ?? false),
            title: Text(l10n.workoutsApplyAll),
          ),
          const Gap(8),
          Row(
            children: [
              TextButton(
                onPressed: () => setState(() {
                  _reps.text = _set.isTimeBased
                      ? '${_set.durationSeconds}'
                      : '${_set.effectiveReps}';
                  _weight.text = _set.effectiveWeightKg.toStringAsFixed(
                    _set.effectiveWeightKg.truncateToDouble() ==
                            _set.effectiveWeightKg
                        ? 0
                        : 1,
                  );
                  _applyToAll = false;
                }),
                child: Text(l10n.workoutsUndoEdit),
              ),
              const Spacer(),
              FilledButton(onPressed: _save, child: Text(l10n.workoutsSave)),
            ],
          ),
        ],
      ),
    );
  }

  void _save() {
    final parsed = int.tryParse(_reps.text.trim());
    final weight = double.tryParse(_weight.text.trim().replaceAll(',', '.'));
    final duration = _set.isTimeBased ? parsed : null;
    Navigator.of(context).pop(
      _SetEditResult(
        reps: _set.isTimeBased ? 0 : (parsed ?? _set.effectiveReps),
        kg: weight ?? _set.effectiveWeightKg,
        durationSeconds: duration,
        applyToAll: _applyToAll,
      ),
    );
  }
}

class _FinishSheet extends StatelessWidget {
  const _FinishSheet({
    required this.elapsed,
    required this.doneSets,
    required this.totalSets,
    required this.calories,
  });

  final Duration elapsed;
  final int doneSets;
  final int totalSets;
  final double calories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.workoutsFinishSummary, style: theme.textTheme.titleLarge),
            const Gap(16),
            _summaryRow(context, l10n.workoutsElapsed, formatDuration(elapsed)),
            _summaryRow(
              context,
              l10n.workoutsSetsDone,
              '$doneSets / $totalSets',
            ),
            _summaryRow(
              context,
              l10n.workoutsCalories,
              '${calories.round()} kcal',
            ),
            const Gap(20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l10n.workoutsConfirmFinish),
              ),
            ),
            const Gap(8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(l10n.cancel),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
