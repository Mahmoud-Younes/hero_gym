import 'package:hero_gym/core/firebase/model_helpers.dart';

class NotificationEvent {
  final String id;
  final String trigger;
  final String allocationNumber;
  final String tokenState;
  final String sendResult;
  final String delivery;
  final DateTime? createdAt;
  final DateTime? openedAt;

  const NotificationEvent({
    required this.id,
    required this.trigger,
    required this.allocationNumber,
    required this.tokenState,
    required this.sendResult,
    required this.delivery,
    this.createdAt,
    this.openedAt,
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
    };
  }
}
