/// واجهة مجردة لخدمة الإشعارات على الجهاز.
///
/// الفصل بين الواجهة والتنفيذ يسمح بتشغيل التطبيق في وضع العرض التجريبي
/// بدون طلب إذن إشعارات أو الاعتماد على إضافات أندرويد.
abstract class LocalNotificationService {
  /// تهيئة القنوات والأذونات، والاشتراك في نقرات الإشعار.
  Future<void> init();

  /// عرض إشعار وارد من FCM أثناء التطبيق في المقدمة.
  Future<void> showMessage({
    required String title,
    required String body,
    required String payload,
  });

  /// جدولة تذكير انتهاء الاشتراك قبل سبعة أيام (نموذج أولي محلي).
  Future<void> scheduleExpiryReminder(DateTime endDate);

  /// الحمولة التي أُرسلت عند النقر على إشعار محلي.
  Stream<String> get taps;
}
