import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/settings/presentation/settings_controller.dart';

void main() {
  test('salva e lê configurações de descanso', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final service = SettingsService(db, DeviceIdService(db));

    expect(await service.getRestSeconds(), 60);
    expect(await service.getRestVibration(), isTrue);
    expect(await service.getRestSound(), 'beep');

    await service.saveRestSeconds(90);
    await service.saveRestVibration(false);
    await service.saveRestSound('bell');

    expect(await service.getRestSeconds(), 90);
    expect(await service.getRestVibration(), isFalse);
    expect(await service.getRestSound(), 'bell');
  });

  test('salva categoria da rotina selecionada', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final service = SettingsService(db, DeviceIdService(db));

    expect(await service.getWorkoutCategory(), 'gym');
    await service.saveWorkoutCategory('calisthenics');
    expect(await service.getWorkoutCategory(), 'calisthenics');
  });

  test('estado preserva os campos em copyWith', () {
    final state = SettingsState(
      restSeconds: 45,
      restVibration: false,
      restSound: 'none',
    );
    final copy = state.copyWith(restSeconds: 60);

    expect(copy.restVibration, isFalse);
    expect(copy.restSound, 'none');
    expect(copy.restSeconds, 60);
  });
}
