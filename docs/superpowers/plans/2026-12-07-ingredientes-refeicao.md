# Gramatura por ingrediente nas refeições — Plano de Implementação

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A IA devolve os ingredientes com gramas e nutrientes; o formulário mostra um campo por ingrediente e recalcula os totais ao editar a grama; tudo fica salvo no banco.

**Architecture:** `IngredientEstimate` entra no domínio junto com funções puras de parsing/soma. A persistência usa uma coluna JSON nullable em `diary_entries` (schema v6), que a sincronização do Drive já propaga. O `DiaryController` resolve o resultado da IA (ingredientes válidos vencem; senão mantém os totais atuais). O `AddEntryFormManager` mantém controllers de gramas e recompõe os campos de nutrientes.

**Tech Stack:** Flutter 3.50.2, Dart 3.14.2, Riverpod codegen, Drift 2.31 + build_runner, intl/gen-l10n.

**Spec:** `docs/superpowers/specs/2026-12-07-ingredientes-refeicao-design.md`

## Global Constraints

- Não adicionar dependências novas.
- Banco: `schemaVersion` passa de 5 para 6; a coluna nova é nullable e a migração usa `m.addColumn`.
- O contrato JSON estrito da IA é mantido; se faltar/for inválido o campo `ingredients`, o comportamento atual continua idêntico.
- Toda string de UI nova precisa existir em `lib/l10n/app_en.arb` e `lib/l10n/app_pt.arb`.
- Commits em português, pequenos e por tarefa.
- Comandos Flutter usam `$env:PATH='D:\src\flutter\bin;'+$env:PATH`.

## Review Focus

- **IA sem ingredientes ou com um item inválido:** não pode quebrar; usa os totais de `metrics` e esconde a seção. Teste em `test/food_analysis_test.dart`.
- **Registro antigo (v5) ou snapshot antigo do Drive:** `ingredients_json` ausente vira lista vazia; o app abre e salva normalmente. Teste em `test/diary_service_ingredients_test.dart` e `test/drive_snapshot_ingredients_test.dart`.
- **Campo de grama vazio ou com vírgula:** vazio não apaga os totais enquanto digita; `120,5` é aceito. Teste em `test/ingredient_draft_test.dart`.
- **Exercício:** nunca mostra seção de ingredientes nem salva ingredientes. Teste em `test/entry_form_ingredients_test.dart`.
- **Editar a grama de um ingrediente:** recalcula calorias e macros pela soma proporcional dos ingredientes. Teste em `test/ingredient_draft_test.dart`.

---

### Task 1: Domínio de ingredientes e resolução da análise

**Files:**
- Modify: `lib/features/diary/domain/diary_entry.dart`
- Create: `lib/features/diary/domain/food_analysis.dart`
- Test: `test/ingredient_estimate_test.dart`
- Test: `test/food_analysis_test.dart`

**Interfaces:**
- Consumes: `NutritionMetricType` e `NutritionMetricTypeX.fromKey` de `lib/core/domain/nutrition_metric.dart`.
- Produces:
  - `class IngredientEstimate { IngredientEstimate({required String name, required double grams, Map<NutritionMetricType, double> metrics = const {}}); final String name; final double grams; final Map<NutritionMetricType, double> metrics; IngredientEstimate scaledTo(double newGrams); Map<String, Object?> toJson(); static IngredientEstimate? tryParse(Map<String, dynamic> json); static Map<NutritionMetricType, double> metricsFrom(Map source); }`
  - `List<IngredientEstimate> parseIngredientEstimates(Object? raw)`
  - `Map<NutritionMetricType, double> sumIngredientMetrics(Iterable<IngredientEstimate> ingredients)`
  - `String encodeIngredients(List<IngredientEstimate> ingredients)`
  - `List<IngredientEstimate> decodeIngredients(String? raw)`
  - `class FoodAnalysisNutrition { const FoodAnalysisNutrition({required Map<NutritionMetricType, double> metrics, required List<IngredientEstimate> ingredients}); }`
  - `FoodAnalysisNutrition resolveFoodAnalysis(Map<String, dynamic> result)`
  - `Map<NutritionMetricType, double> extractFoodMetrics(Map<String, dynamic> result)`
  - `DiaryEntry.ingredients` (`List<IngredientEstimate>`, padrão vazio).

- [ ] **Step 1: Write the failing domain tests**

Create `test/ingredient_estimate_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';

void main() {
  group('IngredientEstimate.scaledTo', () {
    test('escala todos os nutrientes proporcionalmente', () {
      final base = IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.carbs: 28,
          NutritionMetricType.protein: 2.7,
        },
      );

      final scaled = base.scaledTo(150);

      expect(scaled.grams, 150);
      expect(
        scaled.metrics[NutritionMetricType.calories]!,
        closeTo(195, 0.001),
      );
      expect(scaled.metrics[NutritionMetricType.carbs]!, closeTo(42, 0.001));
      expect(
        scaled.metrics[NutritionMetricType.protein]!,
        closeTo(4.05, 0.001),
      );
    });

    test('gramas zero zeram os nutrientes', () {
      final base = IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      );

      final scaled = base.scaledTo(0);

      expect(scaled.metrics[NutritionMetricType.calories], 0);
    });
  });

  group('parseIngredientEstimates', () {
    test('lê ingredientes com metrics aninhadas e vírgula decimal', () {
      final parsed = parseIngredientEstimates([
        {
          'name': 'Arroz',
          'grams': '120,0',
          'metrics': {'calories': '156,0', 'protein': '3,2'},
        },
      ]);

      expect(parsed, hasLength(1));
      expect(parsed.single.name, 'Arroz');
      expect(parsed.single.grams, 120);
      expect(parsed.single.metrics[NutritionMetricType.calories], 156);
      expect(parsed.single.metrics[NutritionMetricType.protein], 3.2);
    });

    test('descarta a lista inteira quando um item é inválido', () {
      final parsed = parseIngredientEstimates([
        {
          'name': 'Arroz',
          'grams': 120,
          'metrics': {'calories': 156},
        },
        {'name': '', 'grams': 0, 'metrics': <String, dynamic>{}},
      ]);

      expect(parsed, isEmpty);
    });

    test('retorna vazio para lista ausente ou vazia', () {
      expect(parseIngredientEstimates(null), isEmpty);
      expect(parseIngredientEstimates(const []), isEmpty);
    });
  });

  group('encodeIngredients/decodeIngredients', () {
    test('faz round-trip de nome, gramas e nutrientes', () {
      final original = [
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {
            NutritionMetricType.calories: 90,
            NutritionMetricType.protein: 5,
          },
        ),
      ];

      final decoded = decodeIngredients(encodeIngredients(original));

      expect(decoded, hasLength(1));
      expect(decoded.single.name, 'Feijão');
      expect(decoded.single.grams, 80);
      expect(decoded.single.metrics[NutritionMetricType.protein], 5);
    });

    test('retorna vazio para nulo, vazio ou JSON inválido', () {
      expect(decodeIngredients(null), isEmpty);
      expect(decodeIngredients(''), isEmpty);
      expect(decodeIngredients('não é json'), isEmpty);
    });
  });

  test('sumIngredientMetrics soma tudo e garante calories', () {
    final total = sumIngredientMetrics([
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.protein: 2.7,
        },
      ),
      IngredientEstimate(
        name: 'Feijão',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 90,
          NutritionMetricType.protein: 5,
        },
      ),
    ]);

    expect(total[NutritionMetricType.calories], 220);
    expect(total[NutritionMetricType.protein], closeTo(7.7, 0.001));
    expect(total.containsKey(NutritionMetricType.calories), isTrue);
  });
}
```

Create `test/food_analysis_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/food_analysis.dart';

void main() {
  test('usa a soma dos ingredientes válidos, ignorando o total da IA', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 999.0},
      'ingredients': [
        {
          'name': 'Arroz',
          'grams': 100,
          'metrics': {'calories': 130, 'protein': 2.7},
        },
        {
          'name': 'Feijão',
          'grams': 80,
          'metrics': {'calories': 90, 'protein': 5},
        },
      ],
    });

    expect(analysis.ingredients, hasLength(2));
    expect(analysis.metrics[NutritionMetricType.calories], 220);
    expect(analysis.metrics[NutritionMetricType.protein], closeTo(7.7, 0.001));
  });

  test('cai para os totais quando ingredients está ausente', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 400.0, 'protein': 30.0},
    });

    expect(analysis.ingredients, isEmpty);
    expect(analysis.metrics[NutritionMetricType.calories], 400);
    expect(analysis.metrics[NutritionMetricType.protein], 30);
  });

  test('cai para os totais quando algum ingrediente é inválido', () {
    final analysis = resolveFoodAnalysis({
      'metrics': {'calories': 400.0},
      'ingredients': [
        {'name': 'Arroz', 'grams': 100, 'metrics': {'calories': 130}},
        {'name': '', 'grams': 0, 'metrics': <String, dynamic>{}},
      ],
    });

    expect(analysis.ingredients, isEmpty);
    expect(analysis.metrics[NutritionMetricType.calories], 400);
  });
}
```

- [ ] **Step 2: Run the tests to verify they fail**

Run: `flutter test test/ingredient_estimate_test.dart test/food_analysis_test.dart`

Expected: FAIL — `IngredientEstimate` / `resolveFoodAnalysis` não definidos.

- [ ] **Step 3: Implement the domain**

Em `lib/features/diary/domain/diary_entry.dart`:
- Adicionar `import 'dart:convert';` e importar `nutrition_metric.dart` (já importado).
- Implementar `IngredientEstimate` com os membros da interface. `scaledTo` multiplica cada métrica por `newGrams / grams`; com `grams <= 0`, devolve métricas zeradas. `tryParse` aceita `grams`/`gramas`/`weight_grams`, usa `metricsFrom` para ler métricas aninhadas ou planas, e devolve `null` se nome vazio, gramas `<= 0` ou nenhuma métrica `> 0`.
- `metricsFrom(Map source)` percorre as entradas, resolve a chave com `NutritionMetricTypeX.fromKey`, aceita `num` ou string com vírgula, ignora chaves desconhecidas e valores não finitos.
- Implementar `parseIngredientEstimates`, `sumIngredientMetrics` (garante `calories` com `putIfAbsent`), `encodeIngredients` (JSON de lista) e `decodeIngredients` (try/catch de `FormatException`).
- Em `DiaryEntry`, trocar o parâmetro para `List<IngredientEstimate>? ingredients`, guardar com `List.unmodifiable(ingredients ?? const [])` e expor `final List<IngredientEstimate> ingredients;`.

Em `lib/features/diary/domain/food_analysis.dart`:
- `FoodAnalysisNutrition`, `resolveFoodAnalysis` e `extractFoodMetrics` conforme a interface. `resolveFoodAnalysis` usa `parseIngredientEstimates(result['ingredients'])`; se não vier vazio, retorna `sumIngredientMetrics`; senão retorna `extractFoodMetrics(result)` e lista vazia.
- `extractFoodMetrics` lê `result['metrics']` (ou o próprio `result`, se ausente), chama `IngredientEstimate.metricsFrom` e garante a chave `calories` (zero).

- [ ] **Step 4: Run the tests to verify they pass**

Run: `flutter test test/ingredient_estimate_test.dart test/food_analysis_test.dart`

Expected: PASS (todos).

- [ ] **Step 5: Commit**

```bash
git add lib/features/diary/domain/diary_entry.dart lib/features/diary/domain/food_analysis.dart test/ingredient_estimate_test.dart test/food_analysis_test.dart
git commit -m "feat: adiciona modelo e parsing de ingredientes com gramas"
```

---

### Task 2: Persistência local e sincronização

**Files:**
- Modify: `lib/core/db/app_database.dart`
- Modify: `lib/features/diary/data/diary_service.dart`
- Modify: `lib/core/services/drive_snapshot.dart`
- Generated: `lib/core/db/app_database.g.dart` (via build_runner)
- Test: `test/diary_service_ingredients_test.dart`
- Test: `test/drive_snapshot_ingredients_test.dart`

**Interfaces:**
- Consumes: `IngredientEstimate`, `encodeIngredients`, `decodeIngredients` (Task 1).
- Produces: coluna `DiaryEntryRow.ingredientsJson` (`String?`), persistida por `DiaryService.addEntry`/`updateEntry` e lida por `getEntriesForDate`; `DriveSnapshot.version` 5.

- [ ] **Step 1: Write the failing persistence tests**

Create `test/diary_service_ingredients_test.dart`:

```dart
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

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    diaryService = DiaryService(db, DeviceIdService(db), SyncService(db: db));
  });

  tearDown(() => db.close());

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
}
```

Create `test/drive_snapshot_ingredients_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/services/drive_snapshot.dart';

void main() {
  test('decodifica snapshot antigo sem o campo ingredientsJson', () {
    final snapshot = DriveSnapshot.decode('''
{
  "version": 4,
  "diaryEntries": [
    {
      "row": {
        "id": "old-1",
        "name": "Oats",
        "type": 0,
        "timestamp": 0,
        "normalizedName": "oats",
        "imagePath": null,
        "icon": "restaurant",
        "status": 0,
        "description": null,
        "durationMinutes": null,
        "updatedAt": 1,
        "updatedBy": "device",
        "deletedAt": null
      },
      "metrics": [{"entryId": "old-1", "type": 0, "value": 100.0}]
    }
  ]
}
''');

    expect(snapshot.diaryEntries, hasLength(1));
    expect(snapshot.diaryEntries['old-1']?.row.ingredientsJson, isNull);
  });
}
```

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/diary_service_ingredients_test.dart test/drive_snapshot_ingredients_test.dart`

Expected: the diary test FAILS because `loaded.ingredients` is empty; the snapshot test FAILS because `ingredientsJson` does not exist yet.

- [ ] **Step 3: Implement the column and the service read/write**

Em `lib/core/db/app_database.dart`:
- Em `DiaryEntries`, adicionar `TextColumn get ingredientsJson => text().nullable()();` depois de `description`.
- Trocar `schemaVersion` para `6`.
- No `onUpgrade`, adicionar `if (from < 6) { await m.addColumn(diaryEntries, diaryEntries.ingredientsJson); }`.

Em `lib/features/diary/data/diary_service.dart`:
- Em `_entryCompanion`, adicionar `ingredientsJson: Value(entry.ingredients.isEmpty ? null : encodeIngredients(entry.ingredients))`.
- Em `_toDomain`, adicionar `ingredients: decodeIngredients(row.ingredientsJson)`.

Em `lib/core/services/drive_snapshot.dart`:
- Trocar `static const int version = 4;` para `5` e atualizar o comentário dizendo que a v5 adicionou `ingredients_json` ao registro.

- [ ] **Step 4: Regenerate drift code**

Run: `dart run build_runner build --delete-conflicting-outputs`

Expected: `lib/core/db/app_database.g.dart` atualizado, sem erros.

- [ ] **Step 5: Run tests to verify they pass**

Run: `flutter test test/diary_service_ingredients_test.dart test/drive_snapshot_ingredients_test.dart`

Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/core/db/app_database.dart lib/core/db/app_database.g.dart lib/features/diary/data/diary_service.dart lib/core/services/drive_snapshot.dart test/diary_service_ingredients_test.dart test/drive_snapshot_ingredients_test.dart
git commit -m "feat: persiste ingredientes das refeicoes no banco e no sync"
```

---

### Task 3: Prompt da IA e preenchimento do registro

**Files:**
- Modify: `lib/core/services/ai_service.dart`
- Modify: `lib/features/diary/application/diary_controller.dart`

**Interfaces:**
- Consumes: `resolveFoodAnalysis`, `extractFoodMetrics`, `FoodAnalysisNutrition` (Task 1); `DiaryEntry.ingredients` (Task 1).
- Produces: resposta de comida com `ingredients[]`; `DiaryEntry` analisado com `ingredients` persistido pela Task 2.

- [ ] **Step 1: Estender o prompt de comida**

Em `_foodMessages`, dentro do bloco `Structure`, adicionar depois de `"metrics"`:

```json
  "ingredients": [
    {
      "name": "Ingredient name",
      "grams": 120.0,
      "metrics": {
        "calories": 156.0,
        "carbs": 34.0,
        "sugars": 0.1,
        "fats": 0.3,
        "saturated_fats": 0.1,
        "protein": 3.2,
        "fiber": 0.5,
        "sodium": 1.0,
        "caffeine": 0.0,
        "water": 80.0
      }
    }
  ],
```

Depois de `Always include all metric keys shown above.`, adicionar:

```text
Always include the "ingredients" array for food, with one entry per visible or described component.
Use grams for each ingredient's portion.
The top-level "metrics" must equal the sum of all ingredient metrics.
```

- [ ] **Step 2: Usar a resolução no controller**

Em `lib/features/diary/application/diary_controller.dart`:
- Importar `package:nutrinutri/features/diary/domain/food_analysis.dart`.
- Em `_updateSuccess`, trocar a montagem de `metrics` por:

```dart
final analysis = entry.type == EntryType.exercise
    ? null
    : resolveFoodAnalysis(result);
final metrics = entry.type == EntryType.exercise
    ? {
        NutritionMetricType.calories:
            extractFoodMetrics(result)[NutritionMetricType.calories] ?? 0,
      }
    : analysis!.metrics;
```

- Incluir `ingredients: analysis?.ingredients ?? const <IngredientEstimate>[]` no `DiaryEntry` atualizado.
- Remover os métodos privados `_extractFoodMetrics`, `_metricValue` e `_toDouble` (agora vivem no domínio); manter `_toInt`.
- Em `_entryWithStatus`, deixar `ingredients` no padrão vazio (entradas em análise/falha não têm ingredientes).

- [ ] **Step 3: Verify**

Run: `flutter analyze`

Expected: 0 erros e 0 warnings (as 34 infos de depreciação existentes podem permanecer).

Run: `flutter test`

Expected: todos os testes passando.

- [ ] **Step 4: Commit**

```bash
git add lib/core/services/ai_service.dart lib/features/diary/application/diary_controller.dart
git commit -m "feat: IA devolve ingredientes com gramas e controller soma os nutrientes"
```

---

### Task 4: Campos de gramas no formulário e textos

**Files:**
- Create: `lib/features/logging/presentation/models/ingredient_draft.dart`
- Modify: `lib/features/logging/presentation/managers/add_entry_form_manager.dart`
- Modify: `lib/features/logging/presentation/add_entry_controller.dart`
- Modify: `lib/features/logging/presentation/widgets/entry_form.dart`
- Modify: `lib/features/logging/presentation/widgets/manual_entry_section.dart`
- Modify: `lib/features/logging/presentation/add_entry_page.dart`
- Modify: `lib/l10n/app_en.arb`, `lib/l10n/app_pt.arb`
- Generated: `lib/l10n/generated/*`
- Test: `test/ingredient_draft_test.dart`
- Test: `test/entry_form_ingredients_test.dart`

**Interfaces:**
- Consumes: `IngredientEstimate`, `sumIngredientMetrics` (Task 1); `DiaryEntry.ingredients` (Task 1).
- Produces:
  - `class IngredientDraft { IngredientDraft(IngredientEstimate base); final IngredientEstimate base; final TextEditingController gramsController; String get name; double? get parsedGrams; IngredientEstimate get currentEstimate; void dispose(); }`
  - `Map<NutritionMetricType, double> totalsForDrafts(Iterable<IngredientDraft> drafts)`
  - `AddEntryFormManager.ingredientDrafts` (`List<IngredientDraft>`)
  - `AddEntryController.saveEntry(..., required List<IngredientEstimate> ingredients)`
  - `EntryForm.ingredientDrafts` (`List<IngredientDraft>`, padrão vazio)

- [ ] **Step 1: Write the failing form tests**

Create `test/ingredient_draft_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';

void main() {
  test('editar a grama recalcula o total proporcional', () {
    final arroz = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 130,
          NutritionMetricType.protein: 2.7,
        },
      ),
    );
    final feijao = IngredientDraft(
      IngredientEstimate(
        name: 'Feijão',
        grams: 100,
        metrics: const {
          NutritionMetricType.calories: 90,
          NutritionMetricType.protein: 5,
        },
      ),
    );

    arroz.gramsController.text = '150';
    final totals = totalsForDrafts([arroz, feijao]);

    expect(totals[NutritionMetricType.calories], 285);
    expect(totals[NutritionMetricType.protein], closeTo(9.05, 0.001));

    arroz.dispose();
    feijao.dispose();
  });

  test('aceita vírgula e detecta campo vazio', () {
    final draft = IngredientDraft(
      IngredientEstimate(
        name: 'Arroz',
        grams: 100,
        metrics: const {NutritionMetricType.calories: 130},
      ),
    );

    draft.gramsController.text = '120,5';
    expect(draft.parsedGrams, 120.5);

    draft.gramsController.text = '';
    expect(draft.parsedGrams, isNull);

    draft.dispose();
  });
}
```

Create `test/entry_form_ingredients_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';
import 'package:nutrinutri/features/logging/presentation/widgets/entry_form.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('mostra um campo de gramas por ingrediente em pt-BR', (tester) async {
    final name = TextEditingController();
    final metrics = {
      for (final type in NutritionMetricType.values)
        type: TextEditingController(),
    };
    final drafts = [
      IngredientDraft(
        IngredientEstimate(
          name: 'Arroz',
          grams: 120,
          metrics: const {NutritionMetricType.calories: 156},
        ),
      ),
      IngredientDraft(
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {NutritionMetricType.calories: 90},
        ),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: EntryForm(
              nameController: name,
              metricControllers: metrics,
              ingredientDrafts: drafts,
              selectedIcon: 'restaurant',
              selectedDate: DateTime(2026, 12, 7),
              selectedTime: const TimeOfDay(hour: 12, minute: 0),
              onIconChanged: (_) {},
              onPickDate: () {},
              onPickTime: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Ingredientes'), findsOneWidget);
    expect(find.text('Arroz (g)'), findsOneWidget);
    expect(find.text('Feijão (g)'), findsOneWidget);

    name.dispose();
    for (final controller in metrics.values) {
      controller.dispose();
    }
    for (final draft in drafts) {
      draft.dispose();
    }
  });

  testWidgets('não mostra seção de ingredientes em exercício', (tester) async {
    final name = TextEditingController();
    final metrics = {
      for (final type in NutritionMetricType.values)
        type: TextEditingController(),
    };

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: EntryForm(
              nameController: name,
              metricControllers: metrics,
              isExercise: true,
              selectedIcon: 'directions_run',
              selectedDate: DateTime(2026, 12, 7),
              selectedTime: const TimeOfDay(hour: 12, minute: 0),
              onIconChanged: (_) {},
              onPickDate: () {},
              onPickTime: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Ingredientes'), findsNothing);

    name.dispose();
    for (final controller in metrics.values) {
      controller.dispose();
    }
  });
}
```

- [ ] **Step 2: Run the tests to verify they fail**

Run: `flutter test test/ingredient_draft_test.dart test/entry_form_ingredients_test.dart`

Expected: FAIL — `IngredientDraft`, `totalsForDrafts` e `ingredientDrafts` não existem.

- [ ] **Step 3: Implement the draft model**

Create `lib/features/logging/presentation/models/ingredient_draft.dart` com:
- `IngredientDraft` guardando `base`, criando `gramsController` com texto formatado (inteiro sem casas; senão 1 casa).
- `parsedGrams`: lê o texto, troca `,` por `.`, retorna `null` se vazio ou inválido.
- `currentEstimate`: `base.scaledTo(parsedGrams ?? base.grams)`.
- `dispose`.
- `totalsForDrafts` chamando `sumIngredientMetrics(drafts.map((draft) => draft.currentEstimate))`.

- [ ] **Step 4: Wire the manager and save path**

Em `add_entry_form_manager.dart`:
- Adicionar `final List<IngredientDraft> ingredientDrafts = [];`.
- Em `initializeWithEntry` e `autofill`, chamar `_setIngredients(entry.ingredients)`.
- `_setIngredients` descarta os drafts antigos, recria a partir dos `IngredientEstimate` e adiciona `draft.gramsController.addListener(_recalculateFromIngredients)`.
- `_recalculateFromIngredients`: se a lista estiver vazia ou algum `parsedGrams` for `null`, retorna sem mexer nos totais; senão calcula `totalsForDrafts`, escreve cada `metricControllers[metric]!.text = _formatMetric(totals[metric] ?? 0)` e chama `onStateChanged()`.
- `dispose` descarta todos os drafts.
- `saveEntry` passa `ingredients: ingredientDrafts.map((draft) => draft.currentEstimate).toList(growable: false)`.

Em `add_entry_controller.dart`:
- Adicionar `required List<IngredientEstimate> ingredients` em `saveEntry`.
- Calcular `final finalIngredients = state.type == EntryType.exercise ? const <IngredientEstimate>[] : ingredients;` e usar `ingredients: finalIngredients` nos dois `DiaryEntry` (edição e criação).

- [ ] **Step 5: Wire the UI**

Em `entry_form.dart`:
- Importar `ingredient_draft.dart`.
- Adicionar `final List<IngredientDraft> ingredientDrafts;` com padrão `const []` no construtor.
- Depois da linha de data/hora e antes da linha de calorias, inserir:

```dart
if (!isExercise && ingredientDrafts.isNotEmpty) ...[
  const Gap(16),
  Text(
    l10n.loggingIngredients,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
  const Gap(8),
  Wrap(
    spacing: 12,
    runSpacing: 12,
    children: [
      for (final draft in ingredientDrafts)
        SizedBox(
          width: 190,
          child: _buildNumericField(
            controller: draft.gramsController,
            labelText: l10n.loggingIngredientGrams(draft.name),
          ),
        ),
    ],
  ),
],
```

Em `manual_entry_section.dart`:
- Adicionar `required this.ingredientDrafts`, o campo `final List<IngredientDraft> ingredientDrafts;` e repassar ao `EntryForm`.

Em `add_entry_page.dart`:
- Passar `ingredientDrafts: _formManager.ingredientDrafts` ao `ManualEntrySection`.

- [ ] **Step 6: Add the localized strings**

Em `lib/l10n/app_en.arb`:

```json
"loggingIngredients": "Ingredients",
"loggingIngredientGrams": "{name} (g)",
"@loggingIngredientGrams": {
  "placeholders": {
    "name": {"type": "String"}
  }
},
```

Em `lib/l10n/app_pt.arb` (sem o bloco `@`, que fica só no template):

```json
"loggingIngredients": "Ingredientes",
"loggingIngredientGrams": "{name} (g)",
```

Run: `flutter gen-l10n`

Expected: `lib/l10n/generated/app_localizations*.dart` atualizados com `loggingIngredients` e `loggingIngredientGrams`.

- [ ] **Step 7: Run the tests to verify they pass**

Run: `flutter test test/ingredient_draft_test.dart test/entry_form_ingredients_test.dart`

Expected: PASS.

Run: `flutter test`

Expected: todos os testes passando.

Run: `flutter analyze`

Expected: 0 erros e 0 warnings.

- [ ] **Step 8: Commit**

```bash
git add lib/features/logging/presentation/models/ingredient_draft.dart lib/features/logging/presentation/managers/add_entry_form_manager.dart lib/features/logging/presentation/add_entry_controller.dart lib/features/logging/presentation/widgets/entry_form.dart lib/features/logging/presentation/widgets/manual_entry_section.dart lib/features/logging/presentation/add_entry_page.dart lib/l10n test/ingredient_draft_test.dart test/entry_form_ingredients_test.dart
git commit -m "feat: mostra campos de gramas por ingrediente e recalcula nutrientes"
```

---

### Task 5: Versão, verificação final e APK

**Files:**
- Modify: `pubspec.yaml` (`version: 1.3.3+6`)

**Interfaces:**
- Consumes: tudo das tarefas anteriores.
- Produces: APK release assinado em `C:\Users\lucas\Downloads\NutriNutri-1.3.3-ptBR.apk`.

- [ ] **Step 1: Bump the version**

Em `pubspec.yaml`, trocar `version: 1.3.2+5` por `version: 1.3.3+6`.

- [ ] **Step 2: Format and verify**

Run: `dart format lib test`

Run: `flutter analyze`

Expected: 0 erros e 0 warnings.

Run: `flutter test`

Expected: todos os testes passando.

- [ ] **Step 3: Build the signed release APK**

```powershell
$env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-21.0.13.10002-hotspot'
$env:ANDROID_HOME='C:\Users\lucas\AppData\Local\Android\Sdk'
$env:PATH='D:\src\flutter\bin;C:\Users\lucas\AppData\Local\Android\Sdk\platform-tools;'+$env:PATH
cd D:\UVV\projetos\nutrinutri
flutter build apk --release
```

Expected: `Built build\app\outputs\flutter-apk\app-release.apk`.

- [ ] **Step 4: Copy and verify the APK**

```powershell
$apk='D:\UVV\projetos\nutrinutri\build\app\outputs\flutter-apk\app-release.apk'
$dest='C:\Users\lucas\Downloads\NutriNutri-1.3.3-ptBR.apk'
Copy-Item $apk $dest -Force
Get-Item $dest | Select-Object FullName,Length,LastWriteTime
& 'C:\Users\lucas\AppData\Local\Android\Sdk\build-tools\36.0.0\apksigner.bat' verify --print-certs $dest
```

Expected: arquivo existe, assinado com o certificado `CN=NutriNutri` (mesma keystore), pronto para instalar por cima.

- [ ] **Step 5: Commit the version bump**

```bash
git add pubspec.yaml
git commit -m "chore: sobe versao para 1.3.3"
```

- [ ] **Step 6: Report**

Informar ao usuário:
- Caminho do APK.
- Que instala por cima do anterior sem perder dados (mesma assinatura).
- Que a seção “Ingredientes” aparece quando a IA identifica componentes; editar a grama recalcula os nutrientes.
- Que registros antigos continuam funcionando, sem ingredientes.
