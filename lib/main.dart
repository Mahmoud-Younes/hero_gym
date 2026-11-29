import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:hero_gym/core/app/auth_gate.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await setupInjector(useMock: false);
  runApp(const AuthGate());
}
