import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/workouts/data/workout_seed.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('seed embutido parseia, tem cinco fichas e séries válidas', () async {
    final raw = jsonDecode(await rootBundle.loadString(workoutSeedAsset));
    final plans = parseWorkoutPlans(raw);

    expect(plans, hasLength(5));
    expect(
      plans.map((plan) => plan.id),
      containsAll(['ficha-a', 'ficha-b', 'ficha-c', 'ficha-d', 'ficha-e']),
    );

    for (final plan in plans) {
      expect(plan.weekdays, isNotEmpty, reason: plan.id);
      expect(plan.exercises, isNotEmpty, reason: plan.id);
      for (final exercise in plan.exercises) {
        expect(exercise.sets, isNotEmpty, reason: exercise.name);
        for (final set in exercise.sets) {
          expect(
            set.isTimeBased || set.reps > 0,
            isTrue,
            reason: '${exercise.name}: série sem repetições nem tempo',
          );
        }
        for (final asset in [exercise.photoAsset, exercise.previewAsset]) {
          expect(asset, isNotNull, reason: '${exercise.name} sem mídia');
          final bytes = await rootBundle.load(asset!);
          expect(bytes.lengthInBytes, greaterThan(0), reason: asset);
        }
      }
    }
  });
}
