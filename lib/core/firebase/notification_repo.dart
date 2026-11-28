import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hero_gym/core/firebase/firestore_schema.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';

abstract class NotificationRepository {
  Future<void> requestPermission();
  Future<void> register();
  Stream<String> registrationIds();
  Future<void> logEvent(NotificationEvent event);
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
  Future<void> logEvent(NotificationEvent event) {
    return _db.collection(FirestorePaths.notificationsLog).add(event.toMap());
  }
}
