import 'package:flutter_test/flutter_test.dart';

import 'package:hero_gym/core/service/push_notification/push_message.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/mock_notification_repo.dart';

void main() {
  test('push payload survives the local notification round trip', () {
    const message = PushMessage(
      title: 'تمت مراجعة طلبك',
      body: 'وافق الإداري',
      target: 'action_reviewed',
      actionId: 'a1',
    );

    final parsed = PushMessage.fromPayload(message.payload);

    expect(parsed.target, 'action_reviewed');
    expect(parsed.actionId, 'a1');
  });

  test('notification inbox exposes unread events and marks them opened', () async {
    final repo = MockNotificationRepository();

    final before = await repo.watchEvents('demo-member').first;
    expect(before.length, 2);
    expect(before.where((e) => !e.isSeen).length, 1);

    await repo.markOpened('demo-n1');
    final after = await repo.watchEvents('demo-member').first;
    expect(after.singleWhere((e) => e.id == 'demo-n1').isSeen, isTrue);

    repo.dispose();
  });

  test('notification event keeps display fields through the map', () {
    final event = NotificationEvent(
      id: 'n1',
      trigger: 'action_reviewed',
      allocationNumber: '',
      tokenState: 'registered',
      sendResult: 'sent',
      delivery: 'sent',
      title: 'تمت مراجعة طلبك',
      body: 'وافق الإداري',
      target: 'action_reviewed',
      authUid: 'demo-member',
      isSeen: false,
    );

    final restored = NotificationEvent.fromMap('n1', event.toMap());

    expect(restored.title, 'تمت مراجعة طلبك');
    expect(restored.authUid, 'demo-member');
    expect(restored.isSeen, isFalse);
  });
}
