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
