/// واجهة مجردة لخدمة التنبيه المحلي.
///
/// الفصل بين الواجهة والتنفيذ يسمح بتشغيل التطبيق في وضع العرض التجريبي
/// بدون طلب إذن إشعارات أو الاعتماد على إضافات أندرويد.
abstract class LocalNotificationService {
  Future<void> init();

  Future<void> scheduleExpiryReminder(DateTime endDate);
}
