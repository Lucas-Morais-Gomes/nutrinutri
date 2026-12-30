import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

part 'app_database.g.dart';

int _nowMs() => DateTime.now().millisecondsSinceEpoch;
const _defaultHomeMetricTypes = 'carbs,fats,protein,fiber,caffeine,water';

mixin AuditColumns on Table {
  IntColumn get updatedAt => integer().clientDefault(_nowMs)();
  TextColumn get updatedBy => text().withDefault(const Constant(''))();
  IntColumn get deletedAt => integer().nullable()();
}

@DataClassName('DiaryEntryRow')
class DiaryEntries extends Table with AuditColumns {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get type => integer()(); // EntryType.index
  IntColumn get timestamp => integer()(); // ms since epoch
  TextColumn get normalizedName => text()();
  TextColumn get imagePath => text().nullable()();
  TextColumn get icon => text().nullable()();
  IntColumn get status =>
      integer().withDefault(const Constant(0))(); // FoodEntryStatus.index
  TextColumn get description => text().nullable()();
  IntColumn get durationMinutes => integer().nullable()();
  TextColumn get ingredientsJson => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('EntryMetricRow')
class EntryMetrics extends Table {
  TextColumn get entryId => text()();
  IntColumn get type => integer()(); // NutritionMetricType.index
  RealColumn get value => real()();

  @override
  Set<Column> get primaryKey => {entryId, type};
}

@DataClassName('UserProfileRow')
class UserProfiles extends Table with AuditColumns {
  IntColumn get id => integer()(); // always 1
  IntColumn get age => integer()();
  RealColumn get weightKg => real()();
  RealColumn get heightCm => real()();
  TextColumn get gender => text()();
  TextColumn get activityLevel => text()();
  TextColumn get homeMetricTypes =>
      text().withDefault(const Constant(_defaultHomeMetricTypes))();
  BoolColumn get isConfigured => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MetricGoalRow')
class MetricGoals extends Table {
  IntColumn get profileId => integer()(); // always 1
  IntColumn get type => integer()(); // NutritionMetricType.index
  RealColumn get value => real()();

  @override
  Set<Column> get primaryKey => {profileId, type};
}

@DataClassName('AppSettingsRow')
class AppSettings extends Table with AuditColumns {
  IntColumn get id => integer()(); // always 1
  TextColumn get apiKey => text().nullable()();
  TextColumn get aiModel =>
      text().withDefault(const Constant('google/gemini-3-flash-preview'))();
  TextColumn get fallbackModel => text().nullable()();
  TextColumn get provider => text().withDefault(const Constant('openrouter'))();
  TextColumn get customBaseUrl => text().nullable()();

  /// UI language override ('en', 'pt'). Null means follow the system locale.
  TextColumn get language => text().nullable()();

  /// Default rest between workout sets, in seconds.
  IntColumn get restSeconds => integer().withDefault(const Constant(60))();

  /// Whether the rest-finished notification vibrates.
  BoolColumn get restVibration => boolean().withDefault(const Constant(true))();

  /// Rest-finished notification sound key (none/beep/bell/system).
  TextColumn get restSound => text().withDefault(const Constant('beep'))();

  /// Last workout category shown in the Treinos tab (gym/calisthenics).
  TextColumn get workoutCategory => text().withDefault(const Constant('gym'))();

  /// Whether Health Connect data is synced automatically and shown.
  BoolColumn get healthSyncEnabled =>
      boolean().withDefault(const Constant(false))();

  /// Epoch milliseconds of the last successful Health Connect sync.
  IntColumn get healthLastSyncAt => integer().nullable()();

  /// Last Health Connect sync error message, cleared on success.
  TextColumn get healthLastSyncError => text().nullable()();

  /// Optional user-supplied guidance appended on top of the built-in
  /// nutritionist (food analysis) instructions.  The default behaviour and the
  /// strict-JSON response contract stay hardcoded; this only adds extra
  /// instructional text.  Null / empty means "use the defaults only".
  TextColumn get nutritionistInstructions => text().nullable()();

  /// Optional user-supplied guidance appended on top of the built-in fitness
  /// trainer (exercise analysis) instructions.  The default behaviour and the
  /// strict-JSON response contract stay hardcoded; this only adds extra
  /// instructional text.  Null / empty means "use the defaults only".
  TextColumn get trainerInstructions => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LocalPrefRow')
class LocalPrefs extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('WorkoutPlanRow')
class WorkoutPlans extends Table with AuditColumns {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get instructor => text().nullable()();

  /// Comma-separated weekdays, 1 = Monday ... 7 = Sunday.
  TextColumn get weekdays => text()();
  TextColumn get coverAsset => text().nullable()();
  IntColumn get seedVersion => integer().withDefault(const Constant(1))();
  TextColumn get focus => text().nullable()();
  TextColumn get cardio => text().nullable()();

  /// Routine the sheet belongs to: 'gym' or 'calisthenics'.
  TextColumn get category => text().withDefault(const Constant('gym'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutExerciseRow')
class WorkoutExercises extends Table with AuditColumns {
  TextColumn get id => text()();
  TextColumn get planId => text()();
  IntColumn get position => integer()();
  TextColumn get name => text()();
  TextColumn get muscleGroup => text().nullable()();
  TextColumn get photoAsset => text().nullable()();
  TextColumn get previewAsset => text().nullable()();

  /// Null means "use the default from settings".
  IntColumn get restSeconds => integer().nullable()();
  RealColumn get met => real().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutExerciseSetRow')
class WorkoutExerciseSets extends Table {
  TextColumn get id => text()();
  TextColumn get exerciseId => text()();
  IntColumn get position => integer()();
  IntColumn get seedReps => integer()();
  RealColumn get seedWeightKg => real()();
  IntColumn get lastReps => integer()();
  RealColumn get lastWeightKg => real()();
  IntColumn get durationSeconds => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutSessionRow')
class WorkoutSessions extends Table with AuditColumns {
  TextColumn get id => text()();
  TextColumn get planId => text()();
  IntColumn get startedAt => integer()();
  IntColumn get finishedAt => integer().nullable()();

  /// WorkoutSessionStatus.index
  IntColumn get status => integer()();
  TextColumn get diaryEntryId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutSetRecordRow')
class WorkoutSetRecords extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text()();
  TextColumn get exerciseId => text()();
  IntColumn get setPosition => integer()();
  IntColumn get reps => integer()();
  RealColumn get weightKg => real()();
  IntColumn get completedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HealthDayRow')
class HealthDays extends Table with AuditColumns {
  /// Local day key in `yyyy-MM-dd` format.
  TextColumn get id => text()();
  RealColumn get activeCalories => real().nullable()();
  RealColumn get basalCalories => real().nullable()();
  RealColumn get totalCalories => real().nullable()();
  IntColumn get steps => integer().nullable()();
  RealColumn get avgHeartRate => real().nullable()();
  RealColumn get restingHeartRate => real().nullable()();
  IntColumn get sleepMinutes => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WorkoutRestStateRow')
class WorkoutRestStates extends Table {
  TextColumn get sessionId => text()();
  TextColumn get exerciseId => text()();
  IntColumn get setPosition => integer()();
  IntColumn get endsAt => integer()();
  TextColumn get channelId => text()();

  @override
  Set<Column> get primaryKey => {sessionId};
}

@DriftDatabase(
  tables: [
    DiaryEntries,
    EntryMetrics,
    UserProfiles,
    MetricGoals,
    AppSettings,
    LocalPrefs,
    WorkoutPlans,
    WorkoutExercises,
    WorkoutExerciseSets,
    WorkoutSessions,
    WorkoutSetRecords,
    WorkoutRestStates,
    HealthDays,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase()
    : super(
        driftDatabase(
          name: 'nutrinutri',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  /// Builds a database backed by an arbitrary executor. Used by the screenshot
  /// harness to inject an in-memory database (`NativeDatabase.memory()`).
  @visibleForTesting
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await _migrateFromV1();
      }
      if (from < 3) {
        await m.addColumn(appSettings, appSettings.nutritionistInstructions);
        await m.addColumn(appSettings, appSettings.trainerInstructions);
      }
      if (from < 4) {
        await m.addColumn(appSettings, appSettings.provider);
        await m.addColumn(appSettings, appSettings.customBaseUrl);
      }
      if (from < 5) {
        await m.addColumn(appSettings, appSettings.language);
      }
      if (from < 6) {
        await m.addColumn(diaryEntries, diaryEntries.ingredientsJson);
      }
      if (from < 7) {
        await m.addColumn(appSettings, appSettings.restSeconds);
        await m.addColumn(appSettings, appSettings.restVibration);
        await m.addColumn(appSettings, appSettings.restSound);
        await m.createTable(workoutPlans);
        await m.createTable(workoutExercises);
        await m.createTable(workoutExerciseSets);
        await m.createTable(workoutSessions);
        await m.createTable(workoutSetRecords);
        await m.createTable(workoutRestStates);
      }
      if (from < 8) {
        await m.addColumn(appSettings, appSettings.workoutCategory);
        // Ao vir de antes da v7, a tabela de fichas acabou de ser criada já
        // com a coluna de categoria; só falta adicioná-la quem vem da v7.
        if (from >= 7) {
          await m.addColumn(workoutPlans, workoutPlans.category);
        }
      }
      if (from < 9) {
        await m.createTable(healthDays);
        await m.addColumn(appSettings, appSettings.healthSyncEnabled);
        await m.addColumn(appSettings, appSettings.healthLastSyncAt);
        await m.addColumn(appSettings, appSettings.healthLastSyncError);
      }
    },
  );

  Future<void> _migrateFromV1() async {
    await customStatement('''
CREATE TABLE diary_entries_new (
  id TEXT NOT NULL PRIMARY KEY,
  name TEXT NOT NULL,
  type INTEGER NOT NULL,
  timestamp INTEGER NOT NULL,
  normalized_name TEXT NOT NULL,
  image_path TEXT,
  icon TEXT,
  status INTEGER NOT NULL DEFAULT 0,
  description TEXT,
  duration_minutes INTEGER,
  updated_at INTEGER NOT NULL,
  updated_by TEXT NOT NULL DEFAULT '',
  deleted_at INTEGER
);
''');

    await customStatement('''
INSERT INTO diary_entries_new (
  id,
  name,
  type,
  timestamp,
  normalized_name,
  image_path,
  icon,
  status,
  description,
  duration_minutes,
  updated_at,
  updated_by,
  deleted_at
)
SELECT
  id,
  name,
  type,
  timestamp,
  normalized_name,
  image_path,
  icon,
  status,
  description,
  duration_minutes,
  updated_at,
  updated_by,
  deleted_at
FROM diary_entries;
''');

    await customStatement('''
CREATE TABLE entry_metrics (
  entry_id TEXT NOT NULL,
  type INTEGER NOT NULL,
  value REAL NOT NULL,
  PRIMARY KEY (entry_id, type)
);
''');

    await customStatement('''
INSERT OR REPLACE INTO entry_metrics (entry_id, type, value)
SELECT id, 0, ROUND(calories * 10) / 10.0
FROM diary_entries;
''');

    await customStatement('''
INSERT OR REPLACE INTO entry_metrics (entry_id, type, value)
SELECT id, 1, ROUND(carbs * 10) / 10.0
FROM diary_entries
WHERE type = 0;
''');

    await customStatement('''
INSERT OR REPLACE INTO entry_metrics (entry_id, type, value)
SELECT id, 3, ROUND(fats * 10) / 10.0
FROM diary_entries
WHERE type = 0;
''');

    await customStatement('''
INSERT OR REPLACE INTO entry_metrics (entry_id, type, value)
SELECT id, 5, ROUND(protein * 10) / 10.0
FROM diary_entries
WHERE type = 0;
''');

    await customStatement('DROP TABLE diary_entries;');
    await customStatement(
      'ALTER TABLE diary_entries_new RENAME TO diary_entries;',
    );

    await customStatement('''
CREATE TABLE user_profiles_new (
  id INTEGER NOT NULL PRIMARY KEY,
  age INTEGER NOT NULL,
  weight_kg REAL NOT NULL,
  height_cm REAL NOT NULL,
  gender TEXT NOT NULL,
  activity_level TEXT NOT NULL,
  home_metric_types TEXT NOT NULL DEFAULT '$_defaultHomeMetricTypes',
  is_configured INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL,
  updated_by TEXT NOT NULL DEFAULT '',
  deleted_at INTEGER
);
''');

    await customStatement('''
INSERT INTO user_profiles_new (
  id,
  age,
  weight_kg,
  height_cm,
  gender,
  activity_level,
  home_metric_types,
  is_configured,
  updated_at,
  updated_by,
  deleted_at
)
SELECT
  id,
  age,
  weight_kg,
  height_cm,
  gender,
  activity_level,
  '$_defaultHomeMetricTypes',
  is_configured,
  updated_at,
  updated_by,
  deleted_at
FROM user_profiles;
''');

    await customStatement('''
CREATE TABLE metric_goals (
  profile_id INTEGER NOT NULL,
  type INTEGER NOT NULL,
  value REAL NOT NULL,
  PRIMARY KEY (profile_id, type)
);
''');

    await customStatement('''
INSERT OR REPLACE INTO metric_goals (profile_id, type, value)
SELECT id, 0, ROUND(goal_calories * 10) / 10.0
FROM user_profiles;
''');

    await customStatement('''
INSERT OR REPLACE INTO metric_goals (profile_id, type, value)
SELECT id, 1, ROUND(goal_carbs * 10) / 10.0
FROM user_profiles
WHERE goal_carbs IS NOT NULL;
''');

    await customStatement('''
INSERT OR REPLACE INTO metric_goals (profile_id, type, value)
SELECT id, 3, ROUND(goal_fat * 10) / 10.0
FROM user_profiles
WHERE goal_fat IS NOT NULL;
''');

    await customStatement('''
INSERT OR REPLACE INTO metric_goals (profile_id, type, value)
SELECT id, 5, ROUND(goal_protein * 10) / 10.0
FROM user_profiles
WHERE goal_protein IS NOT NULL;
''');

    await customStatement('DROP TABLE user_profiles;');
    await customStatement(
      'ALTER TABLE user_profiles_new RENAME TO user_profiles;',
    );
  }
}
