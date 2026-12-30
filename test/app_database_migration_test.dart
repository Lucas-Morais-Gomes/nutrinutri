import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';

void main() {
  test('banco v5 ganha ingredientes e treinos ao migrar para v7', () async {
    final dir = Directory.systemTemp.createTempSync('nutrinutri_migration');
    addTearDown(() {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });
    final file = File('${dir.path}/migrate.db');

    final v6 = AppDatabase.forTesting(NativeDatabase(file));
    await v6.customStatement(
      'ALTER TABLE diary_entries DROP COLUMN ingredients_json',
    );
    await v6.customStatement('DROP TABLE IF EXISTS health_days');
    for (final table in [
      'workout_rest_states',
      'workout_set_records',
      'workout_sessions',
      'workout_exercise_sets',
      'workout_exercises',
      'workout_plans',
    ]) {
      await v6.customStatement('DROP TABLE IF EXISTS $table');
    }
    for (final column in [
      'rest_seconds',
      'rest_vibration',
      'rest_sound',
      'workout_category',
      'health_sync_enabled',
      'health_last_sync_at',
      'health_last_sync_error',
    ]) {
      await v6.customStatement('ALTER TABLE app_settings DROP COLUMN $column');
    }
    await v6.customStatement('PRAGMA user_version = 5');
    await v6.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);

    await db.customStatement(
      "INSERT INTO diary_entries "
      "(id, name, type, timestamp, normalized_name, image_path, icon, status, "
      "description, duration_minutes, updated_at, updated_by, deleted_at) "
      "VALUES ('m1', 'Arroz', 0, 0, 'arroz', NULL, NULL, 0, NULL, NULL, 0, "
      "'device', NULL)",
    );

    final rows = await db.select(db.diaryEntries).get();

    expect(rows, hasLength(1));
    expect(rows.single.ingredientsJson, isNull);
  });
}
