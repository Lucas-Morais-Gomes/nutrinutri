import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/workouts/data/workout_seed.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('seed embutido tem fichas de academia e calistenia válidas', () async {
    final raw = jsonDecode(await rootBundle.loadString(workoutSeedAsset));
    final plans = parseWorkoutPlans(raw);

    expect(plans, hasLength(9));
    expect(
      plans.map((plan) => plan.id),
      containsAll([
        'ficha-a',
        'ficha-b',
        'ficha-c',
        'ficha-d',
        'ficha-e',
        'calistenia-push',
        'calistenia-legs',
        'calistenia-pull',
        'boulder',
      ]),
    );

    final gym = plans
        .where((plan) => plan.category == WorkoutCategory.gym)
        .toList();
    final calisthenics = plans
        .where((plan) => plan.category == WorkoutCategory.calisthenics)
        .toList();
    expect(gym, hasLength(5));
    expect(calisthenics, hasLength(4));

    final byId = {for (final plan in plans) plan.id: plan};
    // Rotina semanal: seg/qua/sex boulder, ter push, qui legs, sáb pull.
    expect(byId['calistenia-push']!.weekdays, {2});
    expect(byId['calistenia-legs']!.weekdays, {4});
    expect(byId['calistenia-pull']!.weekdays, {6});
    expect(byId['boulder']!.weekdays, {1, 3, 5});
    expect(byId['boulder']!.exercises, isEmpty);
    expect(byId['calistenia-push']!.exercises, hasLength(4));
    expect(byId['calistenia-legs']!.exercises, hasLength(5));
    expect(byId['calistenia-pull']!.exercises, hasLength(5));

    for (final plan in plans) {
      expect(plan.weekdays, isNotEmpty, reason: plan.id);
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
