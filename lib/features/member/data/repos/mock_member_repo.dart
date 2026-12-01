import 'dart:async';

import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/models/audit_entry.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';
import 'package:hero_gym/features/member/data/repos/member_repo.dart';

/// مستودع وهمي كامل يعمل في الذاكرة بدون Firebase.
///
/// البيانات ثابتة عند كل تشغيل حتى يسهل شرح التطبيق أثناء العرض،
/// وكل تعديل يبقى داخل الجلسة فقط ولا يكتب في أي مشروع مشترك.
class MockMemberRepository implements MemberRepository {
  final DateTime _now;

  late final List<Member> _members;
  late final List<Subscription> _subscriptions;
  late final List<Service> _services;
  late final List<ActionRequest> _actions;
  final List<AuditEntry> _audit = [];

  late final StreamController<List<Member>> _membersController;
  late final StreamController<List<Subscription>> _subscriptionsController;
  late final StreamController<List<Service>> _servicesController;
  final Map<String?, StreamController<List<ActionRequest>>> _actionControllers =
      {};
  final Map<String, StreamController<Member?>> _memberControllers = {};
  final Map<String, StreamController<Subscription?>> _subscriptionControllers =
      {};

  MockMemberRepository({DateTime? now}) : _now = now ?? DateTime.now() {
    _seed();
    _membersController = StreamController<List<Member>>.broadcast(
      onListen: () => _membersController.add(List.unmodifiable(_members)),
    );
    _subscriptionsController =
        StreamController<List<Subscription>>.broadcast(
      onListen: () =>
          _subscriptionsController.add(List.unmodifiable(_subscriptions)),
    );
    _servicesController = StreamController<List<Service>>.broadcast(
      onListen: () => _servicesController.add(List.unmodifiable(_services)),
    );
  }

  void _seed() {
    _members = [
      Member(
        id: 'm1',
        paperNumber: '1042',
        name: 'خالد العتيبي',
        phone: '05xxxxxxxx',
        email: 'member@herogym.demo',
        authUid: 'demo-member',
        verificationState: 'متحقق منه',
        subscriptionRef: 's1',
        createdAt: _now.subtract(const Duration(days: 320)),
      ),
      Member(
        id: 'm2',
        paperNumber: '1088',
        name: 'سارة منصور',
        phone: '05xxxxxxxx',
        email: 'sara@example.com',
        authUid: '',
        verificationState: 'متحقق منه',
        subscriptionRef: 's2',
        createdAt: _now.subtract(const Duration(days: 210)),
      ),
      Member(
        id: 'm3',
        paperNumber: '1130',
        name: 'يوسف الحارثي',
        phone: '05xxxxxxxx',
        email: '',
        authUid: '',
        verificationState: 'مُدخل',
        subscriptionRef: 's3',
        createdAt: _now.subtract(const Duration(days: 95)),
      ),
      Member(
        id: 'm4',
        paperNumber: '1177',
        name: 'نورة سالم',
        phone: '05xxxxxxxx',
        email: 'noura@example.com',
        authUid: '',
        verificationState: 'متحقق منه',
        subscriptionRef: 's4',
        createdAt: _now.subtract(const Duration(days: 40)),
      ),
    ];

    _subscriptions = [
      _subscription('s1', 'm1', 'شهري', 12),
      _subscription('s2', 'm2', 'ربع سنوي', 74),
      _subscription('s3', 'm3', 'شهري', -4),
      _subscription('s4', 'm4', 'شهري', 3),
    ];

    _services = [
      const Service(
        id: 'v1',
        name: 'تدريب فردي',
        description: 'جلسة مع مدرب مخصص لمدة ساعة',
        active: true,
      ),
      const Service(
        id: 'v2',
        name: 'خطة تغذية',
        description: 'خطة أسبوعية مكتوبة ومتابعة',
        active: true,
      ),
      const Service(
        id: 'v3',
        name: 'جلسة ساونا',
        description: 'حجز جلسة لمدة ٣٠ دقيقة',
        active: true,
      ),
    ];

    _actions = [
      ActionRequest(
        id: 'a1',
        memberId: 'm1',
        type: 'request',
        status: 'جديد',
        note: 'أريد تعديل موعد التدريب',
        createdAt: _now.subtract(const Duration(hours: 3)),
      ),
      ActionRequest(
        id: 'a2',
        memberId: 'm2',
        type: 'request',
        status: 'مقبول',
        note: 'تفعيل خطة التغذية',
        createdAt: _now.subtract(const Duration(days: 2)),
        reviewNote: 'تمت الموافقة وتفعيل الخطة',
      ),
      ActionRequest(
        id: 'a3',
        memberId: 'm4',
        type: 'request',
        status: 'مرفوض',
        note: 'حجز ساونا خارج ساعات العمل',
        createdAt: _now.subtract(const Duration(days: 5)),
        reviewNote: 'الساونا مفتوحة من ٩ صباحاً حتى ٩ مساءً',
      ),
    ];
  }

  Subscription _subscription(String id, String memberId, String plan, int days) {
    final end = DateTime(_now.year, _now.month, _now.day).add(
      Duration(days: days),
    );
    return Subscription(
      id: id,
      memberId: memberId,
      planType: plan,
      startDate: end.subtract(const Duration(days: 30)),
      endDate: end,
      daysRemaining: days,
      asOf: _now,
    );
  }

  Member? _memberByUid(String uid) {
    for (final member in _members) {
      if (member.authUid == uid) return member;
    }
    return null;
  }

  Subscription? _subscriptionFor(String memberId) {
    for (final sub in _subscriptions) {
      if (sub.memberId == memberId) return sub;
    }
    return null;
  }

  StreamController<Member?> _memberController(String uid) =>
      _memberControllers.putIfAbsent(
        uid,
        () => StreamController<Member?>.broadcast(
          onListen: () => _memberController(uid).add(_memberByUid(uid)),
        ),
      );

  StreamController<Subscription?> _subscriptionController(String memberId) =>
      _subscriptionControllers.putIfAbsent(
        memberId,
        () => StreamController<Subscription?>.broadcast(
          onListen: () =>
              _subscriptionController(memberId).add(_subscriptionFor(memberId)),
        ),
      );

  StreamController<List<ActionRequest>> _actionController(String? memberId) =>
      _actionControllers.putIfAbsent(
        memberId,
        () => StreamController<List<ActionRequest>>.broadcast(
          onListen: () => _actionController(memberId).add(
            _filteredActions(memberId),
          ),
        ),
      );

  List<ActionRequest> _filteredActions(String? memberId) {
    final actions = memberId == null
        ? _actions
        : _actions.where((a) => a.memberId == memberId).toList();
    final sorted = List<ActionRequest>.from(actions);
    sorted.sort((a, b) => (b.createdAt ?? _now).compareTo(a.createdAt ?? _now));
    return List.unmodifiable(sorted);
  }

  void _emitAll() {
    _membersController.add(List.unmodifiable(_members));
    _subscriptionsController.add(List.unmodifiable(_subscriptions));
    _servicesController.add(List.unmodifiable(_services));
    for (final entry in _memberControllers.entries) {
      entry.value.add(_memberByUid(entry.key));
    }
    for (final entry in _subscriptionControllers.entries) {
      entry.value.add(_subscriptionFor(entry.key));
    }
    for (final entry in _actionControllers.entries) {
      entry.value.add(_filteredActions(entry.key));
    }
  }

  @override
  Stream<Member?> watchMember(String uid) => _memberController(uid).stream;

  @override
  Future<Member?> getMember(String uid) async => _memberByUid(uid);

  @override
  Future<void> claimMember({
    required String uid,
    required String paperNumber,
    required String email,
  }) async {
    final index = _members.indexWhere((m) => m.paperNumber == paperNumber);
    if (index == -1) {
      throw StateError('لا يوجد عضو ورقى برقم $paperNumber');
    }
    final old = _members[index];
    _members[index] = Member(
      id: old.id,
      paperNumber: old.paperNumber,
      name: old.name,
      phone: old.phone,
      email: email,
      authUid: uid,
      verificationState: 'مُدخل',
      subscriptionRef: old.subscriptionRef,
      createdAt: old.createdAt,
    );
    _audit.add(
      AuditEntry(
        id: 'audit-${_audit.length}',
        actor: uid,
        timestamp: _now,
        oldValue: 'unclaimed',
        newValue: paperNumber,
        source: 'claim_member',
        reason: 'ربط الحساب بالسجل الورقي',
      ),
    );
    _emitAll();
  }

  @override
  Stream<List<Service>> watchServices() => _servicesController.stream;

  @override
  Stream<Subscription?> watchSubscription(String memberId) =>
      _subscriptionController(memberId).stream;

  @override
  Future<void> updateSubscription({
    required String memberId,
    required String planType,
    required DateTime endDate,
    required String actor,
    required String reason,
  }) async {
    final index = _subscriptions.indexWhere((s) => s.memberId == memberId);
    if (index == -1) throw StateError('لا يوجد اشتراك للعضو $memberId');
    final old = _subscriptions[index];
    _subscriptions[index] = Subscription(
      id: old.id,
      memberId: old.memberId,
      planType: planType,
      startDate: old.startDate,
      endDate: endDate,
      daysRemaining: endDate.difference(_now).inDays,
      asOf: _now,
    );
    _audit.add(
      AuditEntry(
        id: 'audit-${_audit.length}',
        actor: actor,
        timestamp: _now,
        oldValue: old.endDate?.toIso8601String() ?? '',
        newValue: endDate.toIso8601String(),
        source: 'manual_edit',
        reason: reason,
      ),
    );
    _emitAll();
  }

  @override
  Future<void> logAudit(AuditEntry entry) async {
    _audit.add(entry);
  }

  @override
  Future<void> createAction(ActionRequest request) async {
    _actions.add(request);
    _emitAll();
  }

  @override
  Stream<List<Member>> watchAllMembers() => _membersController.stream;

  @override
  Stream<List<Subscription>> watchAllSubscriptions() =>
      _subscriptionsController.stream;

  @override
  Stream<List<ActionRequest>> watchActions({String? memberId}) =>
      _actionController(memberId).stream;

  @override
  Future<void> reviewAction({
    required String actionId,
    required String status,
    required String actor,
    required String reason,
  }) async {
    final index = _actions.indexWhere((a) => a.id == actionId);
    if (index == -1) throw StateError('لا يوجد إجراء برقم $actionId');
    final old = _actions[index];
    _actions[index] = ActionRequest(
      id: old.id,
      memberId: old.memberId,
      type: old.type,
      status: status,
      createdAt: old.createdAt,
      note: old.note,
      reviewNote: reason,
    );
    _audit.add(
      AuditEntry(
        id: 'audit-${_audit.length}',
        actor: actor,
        timestamp: _now,
        oldValue: old.status,
        newValue: status,
        source: 'review_action',
        reason: reason,
      ),
    );
    _emitAll();
  }

  @override
  Future<void> saveService(Service service) async {
    final index = _services.indexWhere((s) => s.id == service.id);
    if (index == -1) {
      _services.add(
        Service(
          id: 'v${_services.length + 1}',
          name: service.name,
          description: service.description,
          active: service.active,
        ),
      );
    } else {
      _services[index] = service;
    }
    _emitAll();
  }

  void dispose() {
    _membersController.close();
    _subscriptionsController.close();
    _servicesController.close();
    for (final c in _memberControllers.values) {
      c.close();
    }
    for (final c in _subscriptionControllers.values) {
      c.close();
    }
    for (final c in _actionControllers.values) {
      c.close();
    }
  }
}
