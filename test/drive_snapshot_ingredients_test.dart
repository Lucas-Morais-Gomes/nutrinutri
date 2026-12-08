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

  test('encode/decode preserva ingredientsJson', () {
    final snapshot = DriveSnapshot.decode('''
{
  "version": 5,
  "diaryEntries": [
    {
      "row": {
        "id": "new-1",
        "name": "Prato",
        "type": 0,
        "timestamp": 0,
        "normalizedName": "prato",
        "imagePath": null,
        "icon": "restaurant",
        "status": 0,
        "description": null,
        "durationMinutes": null,
        "ingredientsJson": "[{\\"name\\":\\"Arroz\\",\\"grams\\":120.0,\\"metrics\\":{\\"calories\\":156.0}}]",
        "updatedAt": 1,
        "updatedBy": "device",
        "deletedAt": null
      },
      "metrics": [{"entryId": "new-1", "type": 0, "value": 156.0}]
    }
  ]
}
''');

    final redecoded = DriveSnapshot.decode(snapshot.encode());

    expect(
      redecoded.diaryEntries['new-1']?.row.ingredientsJson,
      contains('Arroz'),
    );
  });
}
