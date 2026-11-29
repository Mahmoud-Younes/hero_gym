import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'package:hero_gym/core/service/notification_service.dart';

/// تنفيذ محلي: يعرض إشعارات FCM في المقدمة ويجدول تذكير الانتهاء.
class FlutterLocalNotificationService implements LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final StreamController<String> _taps = StreamController<String>.broadcast();

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<void> init() async {
    tzdata.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings();
    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: darwin),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload != null) _taps.add(response.payload!);
      },
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  @override
  Future<void> showMessage({
    required String title,
    required String body,
    required String payload,
  }) async {
    await _plugin.show(
      id: payload.hashCode,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'hero_gym_actions',
          'ردود الإدارة',
          channelDescription: 'إشعارات مراجعة طلبات الأعضاء',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: payload,
    );
  }

  @override
  Future<void> scheduleExpiryReminder(DateTime endDate) async {
    final when = endDate.subtract(const Duration(days: 7));
    if (when.isBefore(DateTime.now())) return;
    await _plugin.zonedSchedule(
      id: 1,
      title: 'تذكير الاشتراك',
      body: 'اشتراكك في الجيم يقرب من الانتهاء، جدد خلال ١٤ يوم',
      scheduledDate: tz.TZDateTime.from(when, tz.local),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'expiry_reminder',
          'Expiry reminder',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
