import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';

void main() {
  test(
    'banco v7 ganha categoria nas fichas e na rotina ao migrar para v8',
    () async {
      final dir = Directory.systemTemp.createTempSync(
        'nutrinutri_migration_v8',
      );
      addTearDown(() {
        if (dir.existsSync()) dir.deleteSync(recursive: true);
      });
      final file = File('${dir.path}/migrate.db');

      final v8 = AppDatabase.forTesting(NativeDatabase(file));
      await v8
          .into(v8.appSettings)
          .insert(AppSettingsCompanion.insert(id: const Value(1)));
      await v8
          .into(v8.workoutPlans)
          .insert(
            WorkoutPlansCompanion.insert(
              id: 'ficha-a',
              title: 'Ficha A',
              weekdays: '1',
            ),
          );
      await v8.customStatement(
        'ALTER TABLE workout_plans DROP COLUMN category',
      );
      await v8.customStatement(
        'ALTER TABLE app_settings DROP COLUMN workout_category',
      );
      await v8.customStatement('DROP TABLE IF EXISTS health_days');
      for (final column in [
        'health_sync_enabled',
        'health_last_sync_at',
        'health_last_sync_error',
      ]) {
        await v8.customStatement(
          'ALTER TABLE app_settings DROP COLUMN $column',
        );
      }
      await v8.customStatement('PRAGMA user_version = 7');
      await v8.close();

      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);

      final plan = await db.select(db.workoutPlans).getSingle();
      expect(plan.category, 'gym');

      final settings = await db.select(db.appSettings).getSingle();
      expect(settings.workoutCategory, 'gym');
    },
  );
}
