import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:hero_gym/core/firebase/firestore_schema.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';

abstract class NotificationRepository {
  Future<void> requestPermission();
  Future<void> register();
  Stream<String> registrationIds();

  /// توكن الجهاز الحالي — يُحفظ ليتمكن السيرفر من إرسال رد موجّه.
  Future<String?> currentToken();

  Future<void> saveToken({required String uid, required String token});

  Future<void> logEvent(NotificationEvent event);

  /// صندوق إشعارات العضو، مرتب حسب التاريخ.
  Stream<List<NotificationEvent>> watchEvents(String uid);

  Future<void> markOpened(String eventId);
}

class FirebaseNotificationRepository implements NotificationRepository {
  final FirebaseMessaging _messaging;
  final FirebaseFirestore _db;

  FirebaseNotificationRepository(this._messaging, this._db);

  @override
  Future<void> requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  @override
  Future<void> register() => _messaging.register();

  @override
  Stream<String> registrationIds() => _messaging.onRegistered;

  @override
  Future<String?> currentToken() async {
    final tokenFuture = _messaging.onRegistered.first;
    await _messaging.register();
    try {
      return await tokenFuture.timeout(const Duration(seconds: 5));
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveToken({required String uid, required String token}) async {
    if (uid.isEmpty) return;
    await _db.collection(FirestorePaths.fcmTokens).doc(uid).set({
      'token': token,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> logEvent(NotificationEvent event) {
    return _db.collection(FirestorePaths.notificationsLog).add(event.toMap());
  }

  @override
  Stream<List<NotificationEvent>> watchEvents(String uid) {
    return _db
        .collection(FirestorePaths.notificationsLog)
        .where('authUid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => NotificationEvent.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  @override
  Future<void> markOpened(String eventId) {
    return _db.collection(FirestorePaths.notificationsLog).doc(eventId).update({
      'openedAt': FieldValue.serverTimestamp(),
      'isSeen': false,
    });
  }
}
