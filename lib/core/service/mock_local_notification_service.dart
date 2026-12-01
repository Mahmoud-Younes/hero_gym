import 'dart:async';

import 'package:hero_gym/core/service/notification_service.dart';

/// تنفيذ صامت للعرض التجريبي: لا يُعرض ولا يُجدول إشعارات على الجهاز.
class MockLocalNotificationService implements LocalNotificationService {
  final StreamController<String> _taps = StreamController<String>.broadcast();

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<void> init() async {}

  @override
  Future<void> showMessage({
    required String title,
    required String body,
    required String payload,
  }) async {
    _taps.add(payload);
  }

  @override
  Future<void> scheduleExpiryReminder(DateTime endDate) async {}
}
