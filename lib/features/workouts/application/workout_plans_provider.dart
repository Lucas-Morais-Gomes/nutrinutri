import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/data/workout_seed.dart';

/// Imports the bundled seed (idempotent) and returns the stored sheets.
final workoutPlansProvider = FutureProvider<List<WorkoutPlanRecord>>((
  ref,
) async {
  final repository = ref.watch(workoutRepositoryProvider);
  await repository.importSeed(await loadWorkoutSeed());
  return repository.getPlans();
});
