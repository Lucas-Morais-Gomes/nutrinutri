import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/data/workout_seed.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

/// Imports the bundled seed (idempotent) and returns the stored sheets.
final workoutPlansProvider = FutureProvider<List<WorkoutPlanRecord>>((
  ref,
) async {
  final repository = ref.watch(workoutRepositoryProvider);
  await repository.importSeed(await loadWorkoutSeed());
  return repository.getPlans();
});

/// Routine shown in the Treinos tab (Academia or Calistenia), persisted so the
/// app reopens on the same one. Switching only filters the list; sheets from
/// both routines stay stored.
final workoutCategoryProvider =
    AsyncNotifierProvider<WorkoutCategoryController, WorkoutCategory>(
      WorkoutCategoryController.new,
    );

class WorkoutCategoryController extends AsyncNotifier<WorkoutCategory> {
  @override
  Future<WorkoutCategory> build() async {
    final saved = await ref.read(settingsServiceProvider).getWorkoutCategory();
    return WorkoutCategory.fromKey(saved);
  }

  Future<void> select(WorkoutCategory category) async {
    state = AsyncData(category);
    await ref.read(settingsServiceProvider).saveWorkoutCategory(category.key);
  }
}
