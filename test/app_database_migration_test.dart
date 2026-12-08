import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';

void main() {
  test('banco v5 ganha a coluna de ingredientes ao migrar para v6', () async {
    final dir = Directory.systemTemp.createTempSync('nutrinutri_migration');
    addTearDown(() {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });
    final file = File('${dir.path}/migrate.db');

    final v6 = AppDatabase.forTesting(NativeDatabase(file));
    await v6.customStatement(
      'ALTER TABLE diary_entries DROP COLUMN ingredients_json',
    );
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
