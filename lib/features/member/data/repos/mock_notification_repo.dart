import 'dart:async';

import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';

/// سجل إشعارات وهمي: لا يطلب إذناً ولا يتصل بخادم إشعارات.
class MockNotificationRepository implements NotificationRepository {
  final StreamController<String> _ids = StreamController<String>.broadcast();
  final List<NotificationEvent> events = [];

  @override
  Future<void> requestPermission() async {}

  @override
  Future<void> register() async {
    _ids.add('demo-registration-id');
  }

  @override
  Stream<String> registrationIds() => _ids.stream;

  @override
  Future<void> logEvent(NotificationEvent event) async {
    events.add(event);
  }

  void dispose() => _ids.close();
}
