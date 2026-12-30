import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';

void main() {
  test(
    'banco v6 ganha tabelas de treino e configurações ao migrar para v7',
    () async {
      final dir = Directory.systemTemp.createTempSync(
        'nutrinutri_migration_v7',
      );
      addTearDown(() {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      });
      final file = File('${dir.path}/migrate.db');

      final v7 = AppDatabase.forTesting(NativeDatabase(file));
      await v7
          .into(v7.appSettings)
          .insert(AppSettingsCompanion.insert(id: const Value(1)));
      await v7.customStatement('DROP TABLE IF EXISTS health_days');
      for (final table in [
        'workout_rest_states',
        'workout_set_records',
        'workout_sessions',
        'workout_exercise_sets',
        'workout_exercises',
        'workout_plans',
      ]) {
        await v7.customStatement('DROP TABLE IF EXISTS $table');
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
        await v7.customStatement(
          'ALTER TABLE app_settings DROP COLUMN $column',
        );
      }
      await v7.customStatement('PRAGMA user_version = 6');
      await v7.close();

      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);

      final tables = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
          .get();
      expect(
        tables.map((row) => row.read<String>('name')),
        containsAll([
          'workout_plans',
          'workout_exercises',
          'workout_exercise_sets',
          'workout_sessions',
          'workout_set_records',
          'workout_rest_states',
        ]),
      );

      final settings = await db.select(db.appSettings).getSingle();
      expect(settings.restSeconds, 60);
      expect(settings.restVibration, isTrue);
      expect(settings.restSound, 'beep');
    },
  );
}
