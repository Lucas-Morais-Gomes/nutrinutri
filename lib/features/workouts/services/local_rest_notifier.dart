import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter/services.dart';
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
  static const _settingsChannel = MethodChannel(
    'sk.popelis.nutrinutri/notifications',
  );

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  /// Prepares timezones and the plugin without asking for any permission.
  /// Status checks use this so merely opening Settings does not pop a dialog.
  Future<void> _ensureInitialized() async {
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
  }

  Future<void> initialize() async {
    if (kIsWeb) return;
    await _ensureInitialized();

    try {
      await _android()?.requestNotificationsPermission();
    } catch (error) {
      debugPrint('NutriNutri: permissão de notificação recusada: $error');
    }
  }

  @override
  Future<bool> areNotificationsEnabled() async {
    if (kIsWeb) return false;
    try {
      await _ensureInitialized();
      return await _android()?.areNotificationsEnabled() ?? false;
    } catch (error) {
      debugPrint('NutriNutri: não consegui ler a permissão: $error');
      return false;
    }
  }

  @override
  Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    try {
      await _ensureInitialized();
      final granted = await _android()?.requestNotificationsPermission();
      return granted ?? await areNotificationsEnabled();
    } catch (error) {
      debugPrint('NutriNutri: não consegui pedir a permissão: $error');
      return false;
    }
  }

  @override
  Future<bool> canScheduleExactAlarms() async {
    if (kIsWeb) return false;
    try {
      await _ensureInitialized();
      return await _android()?.canScheduleExactNotifications() ?? false;
    } catch (error) {
      debugPrint('NutriNutri: não consegui ler os alarmes exatos: $error');
      return false;
    }
  }

  @override
  Future<bool> requestExactAlarms() async {
    if (kIsWeb) return false;
    try {
      await _ensureInitialized();
      await _android()?.requestExactAlarmsPermission();
      return await canScheduleExactAlarms();
    } catch (error) {
      debugPrint('NutriNutri: não consegui pedir alarmes exatos: $error');
      return false;
    }
  }

  @override
  Future<void> openNotificationSettings() async {
    if (kIsWeb) return;
    try {
      await _settingsChannel.invokeMethod<void>('openNotificationSettings');
    } catch (error) {
      debugPrint('NutriNutri: não consegui abrir as configurações: $error');
    }
  }

  @override
  Future<bool> isIgnoringBatteryOptimizations() async {
    if (kIsWeb) return true;
    try {
      return await _settingsChannel.invokeMethod<bool>(
            'isIgnoringBatteryOptimizations',
          ) ??
          true;
    } catch (error) {
      debugPrint(
        'NutriNutri: não consegui ler a otimização de bateria: $error',
      );
      return true;
    }
  }

  @override
  Future<bool> requestIgnoreBatteryOptimizations() async {
    if (kIsWeb) return true;
    try {
      await _settingsChannel.invokeMethod<void>(
        'requestIgnoreBatteryOptimizations',
      );
      // The system screen takes the user away; the real state is read again
      // when the app resumes.
      return await isIgnoringBatteryOptimizations();
    } catch (error) {
      debugPrint('NutriNutri: não consegui pedir isenção de bateria: $error');
      return false;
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
    await _ensureInitialized();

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
          // Keep the alert in the shade until the user swipes it away.
          autoCancel: false,
          ongoing: false,
          onlyAlertOnce: false,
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
      await _ensureInitialized();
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
