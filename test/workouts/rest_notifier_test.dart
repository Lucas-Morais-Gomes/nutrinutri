import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/features/workouts/services/rest_notifier.dart';

import 'fake_rest_notifier.dart';

void main() {
  test('canal muda com som e vibração', () {
    expect(restChannelId('beep', true), 'rest_beep_vib');
    expect(restChannelId('beep', false), 'rest_beep_silent');
    expect(restChannelId('none', false), 'rest_none_silent');
  });

  test('fake registra agendamento e cancelamento', () async {
    final fake = FakeRestNotifier();
    await fake.schedule(
      endsAt: DateTime(2026, 12, 10, 10),
      sound: 'bell',
      vibration: false,
      title: 't',
      body: 'b',
    );

    expect(fake.scheduled.single.sound, 'bell');
    expect(fake.scheduled.single.vibration, isFalse);

    await fake.cancel();
    expect(fake.cancelled, isTrue);
  });
}
