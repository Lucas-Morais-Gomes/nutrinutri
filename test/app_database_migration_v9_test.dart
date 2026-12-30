import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';

void main() {
  test('banco v8 ganha tabela de saude e configs ao migrar para v9', () async {
    final dir = Directory.systemTemp.createTempSync('nutrinutri_migration_v9');
    addTearDown(() {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });
    final file = File('${dir.path}/migrate.db');

    final v9 = AppDatabase.forTesting(NativeDatabase(file));
    await v9
        .into(v9.appSettings)
        .insert(
          AppSettingsCompanion.insert(
            id: const Value(1),
            apiKey: const Value('chave'),
          ),
        );
    await v9
        .into(v9.diaryEntries)
        .insert(
          DiaryEntriesCompanion.insert(
            id: 'entrada-1',
            name: 'Arroz',
            type: 0,
            timestamp: 1000,
            normalizedName: 'arroz',
          ),
        );
    await v9.customStatement('DROP TABLE IF EXISTS health_days');
    for (final column in [
      'health_sync_enabled',
      'health_last_sync_at',
      'health_last_sync_error',
    ]) {
      await v9.customStatement('ALTER TABLE app_settings DROP COLUMN $column');
    }
    await v9.customStatement('PRAGMA user_version = 8');
    await v9.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);

    final tables = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    expect(
      tables.map((row) => row.read<String>('name')),
      contains('health_days'),
    );

    final settings = await db.select(db.appSettings).getSingle();
    expect(settings.apiKey, 'chave');
    expect(settings.healthSyncEnabled, isFalse);
    expect(settings.healthLastSyncAt, isNull);
    expect(settings.healthLastSyncError, isNull);

    final entries = await db.select(db.diaryEntries).get();
    expect(entries, hasLength(1));
    expect(entries.single.name, 'Arroz');
  });
}
