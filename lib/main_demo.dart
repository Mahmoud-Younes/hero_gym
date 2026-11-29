import 'package:flutter/material.dart';

import 'package:hero_gym/core/app/demo_app.dart';
import 'package:hero_gym/core/app/demo_config.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';

/// مدخل العرض التجريبي: لا يهيّئ Firebase ويعمل ببيانات وهمية كاملة.
///
/// التشغيل: flutter run -t lib/main_demo.dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DemoConfig.enabled = true;
  await setupInjector(useMock: true);
  runApp(const DemoApp());
}
