import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:nutrinutri/features/workouts/services/rest_notifier.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Real implementation backed by local notifications and exact alarms.
class LocalRestNotifier implements RestNotifier {
  LocalRestNotifier({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const notificationId = 42001;

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    // Tenta uma única vez: se o aparelho recusar, o treino continua sem
    // notificação em vez de repetir o erro a cada série.
    _initialized = true;

    try {
      tzdata.initializeTimeZones();
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } catch (error) {
      debugPrint('NutriNutri: fuso horário indisponível: $error');
    }

    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_stat_rest'),
        ),
      );
    } catch (error) {
      debugPrint('NutriNutri: notificações indisponíveis: $error');
    }

    try {
      await _android()?.requestNotificationsPermission();
    } catch (error) {
      debugPrint('NutriNutri: permissão de notificação recusada: $error');
    }
  }

  @override
  Future<void> schedule({
    required DateTime endsAt,
    required String sound,
    required bool vibration,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    await initialize();

    try {
      final android = _android();
      final channel = _channel(sound, vibration);
      await android?.createNotificationChannel(channel);

      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.high,
          priority: Priority.high,
          playSound: sound != 'none',
          sound: _sound(sound),
          enableVibration: vibration,
          vibrationPattern: vibration
              ? Int64List.fromList([0, 400, 200, 400])
              : null,
          category: AndroidNotificationCategory.alarm,
        ),
      );

      final scheduledDate = tz.TZDateTime.from(endsAt, tz.local);
      try {
        await _plugin.zonedSchedule(
          id: notificationId,
          title: title,
          body: body,
          scheduledDate: scheduledDate,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
      } catch (_) {
        // Exact alarms can be denied on Android 12+. An inexact alarm still
        // notifies the user, possibly a little late.
        await _plugin.zonedSchedule(
          id: notificationId,
          title: title,
          body: body,
          scheduledDate: scheduledDate,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (error) {
      debugPrint(
        'NutriNutri: não consegui agendar o aviso de descanso: $error',
      );
    }
  }

  @override
  Future<void> cancel() async {
    if (kIsWeb) return;
    try {
      await initialize();
      await _plugin.cancel(id: notificationId);
    } catch (error) {
      debugPrint('NutriNutri: não consegui cancelar o aviso: $error');
    }
  }

  AndroidFlutterLocalNotificationsPlugin? _android() {
    return _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
  }

  AndroidNotificationChannel _channel(String sound, bool vibration) {
    return AndroidNotificationChannel(
      restChannelId(sound, vibration),
      'Descanso do treino',
      description: 'Avisa quando o descanso entre séries terminar.',
      importance: Importance.high,
      playSound: sound != 'none',
      sound: _sound(sound),
      enableVibration: vibration,
      vibrationPattern: vibration
          ? Int64List.fromList([0, 400, 200, 400])
          : null,
      showBadge: false,
    );
  }

  AndroidNotificationSound? _sound(String sound) {
    switch (sound) {
      case 'beep':
        return const RawResourceAndroidNotificationSound('rest_beep');
      case 'bell':
        return const RawResourceAndroidNotificationSound('rest_bell');
      case 'system':
      case 'none':
      default:
        return null;
    }
  }
}
