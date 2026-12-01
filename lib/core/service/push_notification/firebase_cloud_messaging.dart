import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:hero_gym/core/service/notification_service.dart';
import 'package:hero_gym/core/service/push_notification/push_message.dart';
import 'package:hero_gym/core/service/push_notification/push_navigation.dart';

/// طبقة FCM الواحدة: إذن، معالجات الحالات الثلاث، وقراءة توكن الجهاز.
///
/// مأخوذ من نمط `asroo_store` لكن بدون اشتراك في موضوع عام؛
/// إشعارات hero_gym موجّهة لعضو واحد بعد مراجعة إجراءه.
class FirebaseCloudMessaging {
  factory FirebaseCloudMessaging() => _instance;

  FirebaseCloudMessaging._();

  static final FirebaseCloudMessaging _instance = FirebaseCloudMessaging._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> init({required LocalNotificationService local}) async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    final allowed =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
    if (!allowed) return;

    // المقدمة: يظهر الإشعار محلياً ولا ننتقل تلقائياً.
    FirebaseMessaging.onMessage.listen((message) {
      final push = _toPush(message);
      local.showMessage(
        title: push.title,
        body: push.body,
        payload: push.payload,
      );
    });

    // الخلفية: الضغط على الإشعار يفتح صندوق الإشعارات.
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => PushNavigation.handle(_toPush(message)),
    );

    // التطبيق كان مغلقاً تماماً.
    final initial = await _messaging.getInitialMessage();
    if (initial != null) PushNavigation.handle(_toPush(initial));
  }

  PushMessage _toPush(RemoteMessage message) {
    return PushMessage(
      title: message.notification?.title ?? 'Hero Gym',
      body: message.notification?.body ?? '',
      target: message.data['target'] as String? ?? 'action_reviewed',
      actionId: message.data['actionId'] as String?,
    );
  }
}
