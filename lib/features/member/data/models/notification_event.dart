import 'package:hero_gym/core/firebase/model_helpers.dart';

/// حدث إشعار قابل للعرض في صندوق العضو وللتتبع في `notifications_log`.
class NotificationEvent {
  final String id;
  final String trigger;
  final String allocationNumber;
  final String tokenState;
  final String sendResult;
  final String delivery;
  final DateTime? createdAt;
  final DateTime? openedAt;

  // حقول العرض في صندوق الإشعارات
  final String title;
  final String body;
  final String target;
  final String? actionId;
  final String? authUid;
  final String? memberId;
  final bool isSeen;

  const NotificationEvent({
    required this.id,
    required this.trigger,
    required this.allocationNumber,
    required this.tokenState,
    required this.sendResult,
    required this.delivery,
    this.createdAt,
    this.openedAt,
    this.title = '',
    this.body = '',
    this.target = '',
    this.actionId,
    this.authUid,
    this.memberId,
    this.isSeen = true,
  });

  factory NotificationEvent.fromMap(String id, Map<String, dynamic> map) {
    return NotificationEvent(
      id: id,
      trigger: (map['trigger'] as String?) ?? '',
      allocationNumber: (map['allocationNumber'] as String?) ?? '',
      tokenState: (map['tokenState'] as String?) ?? '',
      sendResult: (map['sendResult'] as String?) ?? '',
      delivery: (map['delivery'] as String?) ?? '',
      createdAt: dateFrom(map['createdAt']),
      openedAt: dateFrom(map['openedAt']),
      title: (map['title'] as String?) ?? '',
      body: (map['body'] as String?) ?? '',
      target: (map['target'] as String?) ?? '',
      actionId: map['actionId'] as String?,
      authUid: map['authUid'] as String?,
      memberId: map['memberId'] as String?,
      isSeen: (map['isSeen'] as bool?) ?? (map['openedAt'] != null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'trigger': trigger,
      'allocationNumber': allocationNumber,
      'tokenState': tokenState,
      'sendResult': sendResult,
      'delivery': delivery,
      'createdAt': dateTo(createdAt ?? DateTime.now()),
      'openedAt': dateTo(openedAt),
      'title': title,
      'body': body,
      'target': target,
      'actionId': actionId,
      'authUid': authUid,
      'memberId': memberId,
      'isSeen': isSeen,
    };
  }
}
