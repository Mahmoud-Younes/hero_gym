import 'dart:async';

import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';

/// سجل إشعارات وهمي: لا يطلب إذناً ولا يتصل بخادم إشعارات.
class MockNotificationRepository implements NotificationRepository {
  final StreamController<String> _ids = StreamController<String>.broadcast();
  final List<NotificationEvent> events;
  late final StreamController<List<NotificationEvent>> _eventsController;

  MockNotificationRepository({List<NotificationEvent>? seed})
    : events = seed ?? _demoEvents() {
    _eventsController = StreamController<List<NotificationEvent>>.broadcast(
      onListen: () => _emit(),
    );
  }

  static List<NotificationEvent> _demoEvents() {
    final now = DateTime.now();
    return [
      NotificationEvent(
        id: 'demo-n1',
        trigger: 'action_reviewed',
        allocationNumber: '',
        tokenState: 'registered',
        sendResult: 'sent',
        delivery: 'delivered',
        createdAt: now.subtract(const Duration(hours: 2)),
        title: 'تمت مراجعة طلبك',
        body: 'وافق الإداري على طلب خدمة. تفاصيل الرد في شاشة الاشتراك.',
        target: 'action_reviewed',
        actionId: 'a1',
        authUid: 'demo-member',
        memberId: 'm1',
        isSeen: false,
      ),
      NotificationEvent(
        id: 'demo-n2',
        trigger: 'registration',
        allocationNumber: '',
        tokenState: 'registered',
        sendResult: 'none',
        delivery: 'none',
        createdAt: now.subtract(const Duration(days: 3)),
        title: 'تفعيل الإشعارات',
        body: 'تم تجهيز الإشعارات لحسابك.',
        target: 'registration',
        authUid: 'demo-member',
        memberId: 'm1',
        isSeen: true,
      ),
    ];
  }

  void _emit() {
    if (!_eventsController.isClosed) {
      _eventsController.add(List.unmodifiable(events));
    }
  }

  @override
  Future<void> requestPermission() async {}

  @override
  Future<void> register() async {
    _ids.add('demo-registration-id');
  }

  @override
  Stream<String> registrationIds() => _ids.stream;

  @override
  Future<String?> currentToken() async => 'demo-token';

  @override
  Future<void> saveToken({required String uid, required String token}) async {}

  @override
  Future<void> logEvent(NotificationEvent event) async {
    events.add(event);
    _emit();
  }

  @override
  Stream<List<NotificationEvent>> watchEvents(String uid) =>
      _eventsController.stream;

  @override
  Future<void> markOpened(String eventId) async {
    final index = events.indexWhere((e) => e.id == eventId);
    if (index == -1) return;
    final old = events[index];
    events[index] = NotificationEvent(
      id: old.id,
      trigger: old.trigger,
      allocationNumber: old.allocationNumber,
      tokenState: old.tokenState,
      sendResult: old.sendResult,
      delivery: old.delivery,
      createdAt: old.createdAt,
      openedAt: DateTime.now(),
      title: old.title,
      body: old.body,
      target: old.target,
      actionId: old.actionId,
      authUid: old.authUid,
      memberId: old.memberId,
      isSeen: true,
    );
    _emit();
  }

  void dispose() {
    _ids.close();
    _eventsController.close();
  }
}
