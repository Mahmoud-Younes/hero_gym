import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';

enum MemberActionType { request, booking, renewal }

class ExecuteAction {
  final MemberRepository _repository;

  const ExecuteAction(this._repository);

  Future<void> call({
    required String memberId,
    required MemberActionType type,
    required String note,
  }) {
    return _repository.createAction(
      ActionRequest(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        memberId: memberId,
        type: type.name,
        status: 'جديد',
        note: note,
      ),
    );
  }
}
