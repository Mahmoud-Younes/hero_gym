import 'package:flutter_test/flutter_test.dart';

import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/repos/mock_member_repo.dart';

void main() {
  final now = DateTime(2026, 11, 29);

  test('watchMember emits the seeded demo member', () async {
    final repo = MockMemberRepository(now: now);
    final member = await repo.watchMember('demo-member').first;

    expect(member?.name, 'خالد العتيبي');
    expect(member?.paperNumber, '1042');
    expect(member?.isVerified, isTrue);
    repo.dispose();
  });

  test('createAction appends an action for the member', () async {
    final repo = MockMemberRepository(now: now);
    final before = await repo.watchActions(memberId: 'm1').first;

    await repo.createAction(
      ActionRequest(
        id: 'test-action',
        memberId: 'm1',
        type: 'request',
        status: 'جديد',
        note: 'ملاحظة تجريبية',
        createdAt: now,
      ),
    );
    final after = await repo.watchActions(memberId: 'm1').first;

    expect(after.length, before.length + 1);
    expect(after.first.id, 'test-action');
    repo.dispose();
  });
}
