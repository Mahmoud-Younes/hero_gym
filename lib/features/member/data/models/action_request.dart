import 'package:hero_gym/core/firebase/model_helpers.dart';

class ActionRequest {
  final String id;
  final String memberId;
  final String type;
  final String status;
  final DateTime? createdAt;
  final String note;
  final String? reviewNote;

  const ActionRequest({
    required this.id,
    required this.memberId,
    required this.type,
    required this.status,
    this.createdAt,
    required this.note,
    this.reviewNote,
  });

  factory ActionRequest.fromMap(String id, Map<String, dynamic> map) {
    return ActionRequest(
      id: id,
      memberId: (map['memberId'] as String?) ?? '',
      type: (map['type'] as String?) ?? '',
      status: (map['status'] as String?) ?? 'جديد',
      createdAt: dateFrom(map['createdAt']),
      note: (map['note'] as String?) ?? '',
      reviewNote: map['reviewNote'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'memberId': memberId,
      'type': type,
      'status': status,
      'createdAt': dateTo(createdAt ?? DateTime.now()),
      'note': note,
      if (reviewNote != null) 'reviewNote': reviewNote,
    };
  }
}
