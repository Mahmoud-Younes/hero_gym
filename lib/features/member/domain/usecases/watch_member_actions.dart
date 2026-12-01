import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';

class WatchMemberActions {
  final MemberRepository _repository;

  const WatchMemberActions(this._repository);

  Stream<List<ActionRequest>> call(String memberId) {
    return _repository.watchActions(memberId: memberId);
  }
}
