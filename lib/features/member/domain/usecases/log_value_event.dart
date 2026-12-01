import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/member/data/models/audit_entry.dart';

class LogValueEvent {
  final MemberRepository _repository;

  const LogValueEvent(this._repository);

  Future<void> call({
    required String memberId,
    required String event,
    required String detail,
  }) {
    return _repository.logAudit(
      AuditEntry(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        actor: memberId,
        timestamp: DateTime.now(),
        oldValue: '',
        newValue: detail,
        source: 'value_event',
        reason: event,
      ),
    );
  }
}
