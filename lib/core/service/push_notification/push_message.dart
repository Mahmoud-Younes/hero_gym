/// رسالة إشعار محايدة بين FCM وواجهة التطبيق.
class PushMessage {
  final String title;
  final String body;
  final String target;
  final String? actionId;

  const PushMessage({
    required this.title,
    required this.body,
    required this.target,
    this.actionId,
  });

  /// حمولة تُمرَّر للإشعار المحلي ثم تُقرأ عند النقر.
  String get payload => '$target|${actionId ?? ''}';

  static PushMessage fromPayload(String payload) {
    final parts = payload.split('|');
    return PushMessage(
      title: '',
      body: '',
      target: parts.isNotEmpty ? parts[0] : '',
      actionId: parts.length > 1 && parts[1].isNotEmpty ? parts[1] : null,
    );
  }
}
