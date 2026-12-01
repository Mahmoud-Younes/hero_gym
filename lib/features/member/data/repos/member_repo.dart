import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hero_gym/core/firebase/firestore_schema.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/models/audit_entry.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

abstract class MemberRepository {
  Stream<Member?> watchMember(String uid);
  Future<Member?> getMember(String uid);
  Future<void> claimMember({
    required String uid,
    required String paperNumber,
    required String email,
  });
  Stream<List<Service>> watchServices();
  Stream<Subscription?> watchSubscription(String memberId);
  Future<void> updateSubscription({
    required String memberId,
    required String planType,
    required DateTime endDate,
    required String actor,
    required String reason,
  });
  Future<void> logAudit(AuditEntry entry);
  Future<void> createAction(ActionRequest request);
  Stream<List<Member>> watchAllMembers();
  Stream<List<Subscription>> watchAllSubscriptions();
  Stream<List<ActionRequest>> watchActions({String? memberId});
  Future<void> reviewAction({
    required String actionId,
    required String status,
    required String actor,
    required String reason,
  });
  Future<void> saveService(Service service);
}

class FirebaseMemberRepository implements MemberRepository {
  final FirebaseFirestore _db;

  FirebaseMemberRepository(this._db);

  @override
  Stream<Member?> watchMember(String uid) {
    return _db
        .collection(FirestorePaths.members)
        .where('authUid', isEqualTo: uid)
        .limit(1)
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return null;
          final doc = snapshot.docs.first;
          return Member.fromMap(doc.id, doc.data());
        });
  }

  @override
  Future<Member?> getMember(String uid) async {
    final snapshot = await _db
        .collection(FirestorePaths.members)
        .where('authUid', isEqualTo: uid)
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) return null;
    final doc = snapshot.docs.first;
    return Member.fromMap(doc.id, doc.data());
  }

  @override
  Future<void> claimMember({
    required String uid,
    required String paperNumber,
    required String email,
  }) async {
    final snapshot = await _db
        .collection(FirestorePaths.members)
        .where('paperNumber', isEqualTo: paperNumber)
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) {
      throw StateError('No paper member found for number $paperNumber');
    }
    final doc = snapshot.docs.first;
    await doc.reference.update({
      'authUid': uid,
      'email': email,
      'verificationState': 'مُدخل',
    });
    await logAudit(
      AuditEntry(
        id: _db.collection(FirestorePaths.auditLog).doc().id,
        actor: uid,
        timestamp: DateTime.now(),
        oldValue: 'unclaimed',
        newValue: paperNumber,
        source: 'claim_member',
        reason: 'Member claimed the paper record',
      ),
    );
  }

  @override
  Stream<List<Service>> watchServices() {
    return _db
        .collection(FirestorePaths.services)
        .where('active', isEqualTo: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Service.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  @override
  Stream<Subscription?> watchSubscription(String memberId) {
    return _db
        .collection(FirestorePaths.subscriptions)
        .where('memberId', isEqualTo: memberId)
        .limit(1)
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return null;
          final doc = snapshot.docs.first;
          return Subscription.fromMap(doc.id, doc.data());
        });
  }

  @override
  Future<void> updateSubscription({
    required String memberId,
    required String planType,
    required DateTime endDate,
    required String actor,
    required String reason,
  }) async {
    final query = await _db
        .collection(FirestorePaths.subscriptions)
        .where('memberId', isEqualTo: memberId)
        .limit(1)
        .get();
    if (query.docs.isEmpty) {
      throw StateError('No subscription for member $memberId');
    }
    final docRef = query.docs.first.reference;
    final now = DateTime.now();
    await _db.runTransaction((transaction) async {
      final fresh = await transaction.get(docRef);
      final oldEnd = dateFromMap(fresh.data()?['endDate']);
      transaction.update(docRef, {
        'planType': planType,
        'endDate': endDate,
        'daysRemaining': endDate.difference(now).inDays,
        'asOf': now,
      });
      final auditRef = _db.collection(FirestorePaths.auditLog).doc();
      transaction.set(auditRef, {
        'actor': actor,
        'timestamp': now,
        'oldValue': oldEnd?.toIso8601String() ?? '',
        'newValue': endDate.toIso8601String(),
        'source': 'manual_edit',
        'reason': reason,
      });
    });
  }

  @override
  Future<void> logAudit(AuditEntry entry) {
    return _db.collection(FirestorePaths.auditLog).add(entry.toMap());
  }

  @override
  Future<void> createAction(ActionRequest request) {
    return _db.collection(FirestorePaths.actions).add(request.toMap());
  }

  @override
  Stream<List<Member>> watchAllMembers() {
    return _db
        .collection(FirestorePaths.members)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Member.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  @override
  Stream<List<Subscription>> watchAllSubscriptions() {
    return _db
        .collection(FirestorePaths.subscriptions)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Subscription.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  @override
  Stream<List<ActionRequest>> watchActions({String? memberId}) {
    Query<Map<String, dynamic>> query = _db.collection(FirestorePaths.actions);
    if (memberId != null) {
      query = query.where('memberId', isEqualTo: memberId);
    }
    final epoch = DateTime.fromMillisecondsSinceEpoch(0);
    return query.snapshots().map((snapshot) {
      final actions = snapshot.docs
          .map((doc) => ActionRequest.fromMap(doc.id, doc.data()))
          .toList();
      actions.sort(
        (a, b) => (b.createdAt ?? epoch).compareTo(a.createdAt ?? epoch),
      );
      return actions;
    });
  }

  @override
  Future<void> reviewAction({
    required String actionId,
    required String status,
    required String actor,
    required String reason,
  }) async {
    final actionRef = _db.collection(FirestorePaths.actions).doc(actionId);
    final now = DateTime.now();
    await _db.runTransaction((transaction) async {
      final fresh = await transaction.get(actionRef);
      if (!fresh.exists) throw StateError('Action $actionId no longer exists');
      transaction.update(actionRef, {
        'status': status,
        'reviewedAt': now,
        'reviewedBy': actor,
        'reviewNote': reason,
      });
      final auditRef = _db.collection(FirestorePaths.auditLog).doc();
      transaction.set(auditRef, {
        'actor': actor,
        'timestamp': now,
        'oldValue': fresh.data()?['status'] ?? '',
        'newValue': status,
        'source': 'review_action',
        'reason': reason,
      });
    });
  }

  @override
  Future<void> saveService(Service service) {
    final ref = service.id.isEmpty
        ? _db.collection(FirestorePaths.services).doc()
        : _db.collection(FirestorePaths.services).doc(service.id);
    return ref.set(service.toMap(), SetOptions(merge: true));
  }
}

DateTime? dateFromMap(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  return null;
}
