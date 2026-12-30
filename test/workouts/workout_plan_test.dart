import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

void main() {
  test('lê plano com exercícios, séries e dias da semana', () {
    final plans = parseWorkoutPlans({
      'version': 1,
      'plans': [
        {
          'id': 'ficha-b',
          'title': 'Ficha B',
          'instructor': 'Prof. Carolina',
          'weekdays': [1, 2, 3, 4, 5, 6],
          'exercises': [
            {
              'id': 'remada-alta',
              'name': '01 - Remada Alta (polia)',
              'muscleGroup': 'costas',
              'restSeconds': 60,
              'sets': [
                {'reps': 12, 'weightKg': 12.5},
                {'reps': 10, 'weightKg': 15},
              ],
            },
          ],
        },
      ],
    });

    expect(plans.single.title, 'Ficha B');
    expect(plans.single.instructor, 'Prof. Carolina');
    expect(plans.single.weekdays, {1, 2, 3, 4, 5, 6});
    expect(plans.single.exercises.single.sets.last.weightKg, 15);
  });

  test('descarta plano sem id ou sem título e ignora dias fora de 1..7', () {
    final plans = parseWorkoutPlans({
      'plans': [
        {'id': '', 'title': 'X', 'exercises': []},
        {
          'id': 'ok',
          'title': 'Ok',
          'weekdays': [0, 7, 8],
          'exercises': [],
        },
      ],
    });

    expect(plans, hasLength(1));
    expect(plans.single.weekdays, {7});
  });

  test('encodeWeekdays/decodeWeekdays fazem round-trip', () {
    expect(decodeWeekdays(encodeWeekdays({1, 3, 7})), {1, 3, 7});
    expect(decodeWeekdays(''), isEmpty);
    expect(decodeWeekdays('1, 3, x, 9'), {1, 3});
  });

  test('métricas ausentes ficam nulas e séries inválidas são descartadas', () {
    final plans = parseWorkoutPlans({
      'plans': [
        {
          'id': 'p',
          'title': 'P',
          'exercises': [
            {
              'id': 'e',
              'name': 'E',
              'sets': [
                {'reps': 0, 'weightKg': 10},
                {'reps': 12, 'weightKg': -1},
                {'reps': 12, 'weightKg': 10},
              ],
            },
          ],
        },
      ],
    });

    expect(plans.single.exercises.single.restSeconds, isNull);
    expect(plans.single.exercises.single.sets, hasLength(1));
  });

  test('série por tempo aceita durationSeconds e dispensa repetições', () {
    final plans = parseWorkoutPlans({
      'plans': [
        {
          'id': 'p',
          'title': 'P',
          'exercises': [
            {
              'id': 'prancha',
              'name': 'Prancha',
              'sets': [
                {'durationSeconds': 30, 'weightKg': 0},
              ],
            },
          ],
        },
      ],
    });

    final set = plans.single.exercises.single.sets.single;
    expect(set.isTimeBased, isTrue);
    expect(set.durationSeconds, 30);
    expect(set.reps, 0);
  });

  test('aceita decimais com vírgula vindos de JSON de texto', () {
    final plans = parseWorkoutPlans({
      'plans': [
        {
          'id': 'p',
          'title': 'P',
          'exercises': [
            {
              'id': 'e',
              'name': 'E',
              'sets': [
                {'reps': '12', 'weightKg': '12,5'},
              ],
            },
          ],
        },
      ],
    });

    expect(plans.single.exercises.single.sets.single.weightKg, 12.5);
  });

  test('categoria padrão é academia e calistenia é lida do JSON', () {
    final plans = parseWorkoutPlans({
      'plans': [
        {
          'id': 'ficha-a',
          'title': 'Ficha A',
          'weekdays': [1],
          'exercises': [],
        },
        {
          'id': 'calis-push',
          'title': 'Calistenia — Push',
          'category': 'calisthenics',
          'weekdays': [2],
          'exercises': [],
        },
        {
          'id': 'boulder',
          'title': 'Boulder',
          'modality': 'calisthenics',
          'weekdays': [1, 3, 5],
          'exercises': [],
        },
      ],
    });

    expect(plans[0].category, WorkoutCategory.gym);
    expect(plans[1].category, WorkoutCategory.calisthenics);
    expect(plans[2].category, WorkoutCategory.calisthenics);
    expect(WorkoutCategory.fromKey('desconhecida'), WorkoutCategory.gym);
  });
}
