import 'package:hero_gym/core/firebase/model_helpers.dart';

class AuditEntry {
  final String id;
  final String actor;
  final DateTime? timestamp;
  final String oldValue;
  final String newValue;
  final String source;
  final String reason;

  const AuditEntry({
    required this.id,
    required this.actor,
    this.timestamp,
    required this.oldValue,
    required this.newValue,
    required this.source,
    required this.reason,
  });

  factory AuditEntry.fromMap(String id, Map<String, dynamic> map) {
    return AuditEntry(
      id: id,
      actor: (map['actor'] as String?) ?? '',
      timestamp: dateFrom(map['timestamp']),
      oldValue: (map['oldValue'] as String?) ?? '',
      newValue: (map['newValue'] as String?) ?? '',
      source: (map['source'] as String?) ?? '',
      reason: (map['reason'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'actor': actor,
      'timestamp': dateTo(timestamp ?? DateTime.now()),
      'oldValue': oldValue,
      'newValue': newValue,
      'source': source,
      'reason': reason,
    };
  }
}
