/// علامة وضع العرض التجريبي.
///
/// تُضبط من `main_demo.dart` قبل تشغيل التطبيق، وتُستخدم لإخفاء
/// إجراءات الإنتاج (مثل تسجيل الخروج) أثناء العرض للعميل.
abstract final class DemoConfig {
  static bool enabled = false;
}
