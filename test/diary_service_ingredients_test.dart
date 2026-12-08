import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/sync_service.dart';
import 'package:nutrinutri/features/diary/data/diary_service.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';

void main() {
  late AppDatabase db;
  late DiaryService diaryService;

  // GoogleSignIn can only be initialized once per process, so every test in
  // this file shares one service and uses a distinct day.
  setUpAll(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    diaryService = DiaryService(db, DeviceIdService(db), SyncService(db: db));
  });

  tearDownAll(() => db.close());

  test('salva e lê ingredientes com gramas e nutrientes', () async {
    final day = DateTime(2026, 3, 10);
    await diaryService.addEntry(
      DiaryEntry(
        id: 'com-ingredientes',
        name: 'Prato',
        timestamp: day.add(const Duration(hours: 12)),
        metrics: const {NutritionMetricType.calories: 246},
        ingredients: [
          IngredientEstimate(
            name: 'Arroz',
            grams: 120,
            metrics: const {
              NutritionMetricType.calories: 156,
              NutritionMetricType.protein: 3.2,
            },
          ),
        ],
      ),
    );

    final loaded = (await diaryService.getEntriesForDate(day)).single;

    expect(loaded.ingredients, hasLength(1));
    expect(loaded.ingredients.single.name, 'Arroz');
    expect(loaded.ingredients.single.grams, 120);
    expect(
      loaded.ingredients.single.metrics[NutritionMetricType.calories],
      156,
    );
  });

  test('atualiza os ingredientes de um registro existente', () async {
    final day = DateTime(2026, 3, 11);
    await diaryService.addEntry(
      DiaryEntry(
        id: 'atualiza',
        name: 'Prato',
        timestamp: day.add(const Duration(hours: 12)),
        metrics: const {NutritionMetricType.calories: 100},
        ingredients: [
          IngredientEstimate(
            name: 'Arroz',
            grams: 100,
            metrics: const {NutritionMetricType.calories: 100},
          ),
        ],
      ),
    );

    await diaryService.updateEntry(
      DiaryEntry(
        id: 'atualiza',
        name: 'Prato',
        timestamp: day.add(const Duration(hours: 12)),
        metrics: const {NutritionMetricType.calories: 150},
        ingredients: [
          IngredientEstimate(
            name: 'Arroz',
            grams: 150,
            metrics: const {NutritionMetricType.calories: 150},
          ),
        ],
      ),
    );

    final loaded = (await diaryService.getEntriesForDate(day)).single;
    expect(loaded.ingredients.single.grams, 150);
  });

  test('registro sem ingredientes continua válido', () async {
    final day = DateTime(2026, 3, 12);
    await diaryService.addEntry(
      DiaryEntry(
        id: 'sem-ingredientes',
        name: 'Água',
        timestamp: day.add(const Duration(hours: 9)),
        metrics: const {NutritionMetricType.water: 500},
      ),
    );

    final loaded = (await diaryService.getEntriesForDate(day)).single;
    expect(loaded.ingredients, isEmpty);
  });

  test('sugestões do histórico trazem os ingredientes', () async {
    final day = DateTime(2026, 3, 13);
    await diaryService.addEntry(
      DiaryEntry(
        id: 'sugestao',
        name: 'Strogonoff de frango',
        timestamp: day.add(const Duration(hours: 12)),
        metrics: const {NutritionMetricType.calories: 350},
        ingredients: [
          IngredientEstimate(
            name: 'Arroz',
            grams: 120,
            metrics: const {NutritionMetricType.calories: 156},
          ),
        ],
      ),
    );

    final suggestions = await diaryService.searchEntrySuggestions(
      'Strogonoff',
      type: EntryType.food,
    );

    expect(suggestions, isNotEmpty);
    expect(suggestions.first.ingredients, hasLength(1));
    expect(suggestions.first.ingredients.single.name, 'Arroz');
  });
}
