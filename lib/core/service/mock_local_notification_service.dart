import 'package:hero_gym/core/service/notification_service.dart';

/// تنفيذ صامت للعرض التجريبي: لا يُجدول إشعارات على الجهاز.
class MockLocalNotificationService implements LocalNotificationService {
  @override
  Future<void> init() async {}

  @override
  Future<void> scheduleExpiryReminder(DateTime endDate) async {}
}
