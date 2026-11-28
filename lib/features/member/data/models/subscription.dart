import 'package:hero_gym/core/firebase/model_helpers.dart';

class Subscription {
  final String id;
  final String memberId;
  final String planType;
  final DateTime? startDate;
  final DateTime? endDate;
  final int daysRemaining;
  final DateTime? asOf;

  const Subscription({
    required this.id,
    required this.memberId,
    required this.planType,
    this.startDate,
    this.endDate,
    required this.daysRemaining,
    this.asOf,
  });

  bool get expired => endDate != null && DateTime.now().isAfter(endDate!);

  factory Subscription.fromMap(String id, Map<String, dynamic> map) {
    return Subscription(
      id: id,
      memberId: (map['memberId'] as String?) ?? '',
      planType: (map['planType'] as String?) ?? 'شهري',
      startDate: dateFrom(map['startDate']),
      endDate: dateFrom(map['endDate']),
      daysRemaining: (map['daysRemaining'] as num?)?.toInt() ?? 0,
      asOf: dateFrom(map['asOf']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'memberId': memberId,
      'planType': planType,
      'startDate': dateTo(startDate),
      'endDate': dateTo(endDate),
      'daysRemaining': daysRemaining,
      'asOf': dateTo(asOf),
    };
  }
}
