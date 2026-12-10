import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

/// Asset that holds the workout sheets shown in the app.
const workoutSeedAsset = 'assets/workouts/plans.json';

/// Loads and parses the bundled workout seed.
Future<List<WorkoutPlan>> loadWorkoutSeed() async {
  final raw = await rootBundle.loadString(workoutSeedAsset);
  return parseWorkoutPlans(jsonDecode(raw));
}
