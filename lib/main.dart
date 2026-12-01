import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:hero_gym/core/app/auth_gate.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/service/notification_service.dart';
import 'package:hero_gym/core/service/push_notification/firebase_cloud_messaging.dart';
import 'package:hero_gym/core/service/push_notification/push_navigation.dart';
import 'package:hero_gym/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await setupInjector(useMock: false);

  final local = sl<LocalNotificationService>();
  await FirebaseCloudMessaging().init(local: local);
  local.taps.listen(PushNavigation.onPayload);

  runApp(const AuthGate());
}
