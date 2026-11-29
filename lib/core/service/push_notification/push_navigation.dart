import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/core/service/push_notification/push_message.dart';

/// يوجّه النقر على الإشعار إلى صندوق الإشعارات داخل التطبيق.
class PushNavigation {
  const PushNavigation._();

  static String? _pendingPayload;

  /// من FCM عند فتح التطبيق من إشعار في الخلفية أو بعد الإغلاق.
  static void handle(PushMessage message) => _go(message.payload);

  /// من الإشعار المحلي عندما يضغط العضو على الإشعار نفسه.
  static void onPayload(String payload) => _go(payload);

  static void _go(String payload) {
    final context = sl<GlobalKey<NavigatorState>>().currentContext;
    if (context == null) {
      _pendingPayload = payload;
      return;
    }
    Navigator.of(context).pushNamed(Routes.notifications);
  }

  /// يُستدعى بعد أول رسم للتطبيق لتنفيذ أي تنقل انتظر اكتمال التهيئة.
  static void flushPending() {
    final payload = _pendingPayload;
    if (payload == null) return;
    _pendingPayload = null;
    onPayload(payload);
  }
}
