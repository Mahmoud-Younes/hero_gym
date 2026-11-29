import 'package:flutter/material.dart';

import 'package:hero_gym/core/app/demo_home_screen.dart';
import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/features/admin/ui/admin_screen.dart';
import 'package:hero_gym/features/member/ui/member_screen.dart';
import 'package:hero_gym/features/notifications/ui/notifications_screen.dart';

/// توجيه مستقل لوضع العرض حتى لا يتأثر تطبيق الإنتاج بمسارات Demo.
class DemoRouter {
  const DemoRouter._();

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    return switch (settings.name) {
      Routes.demoHome => MaterialPageRoute(builder: (_) => const DemoHomeScreen()),
      Routes.admin => MaterialPageRoute(builder: (_) => const AdminScreen()),
      Routes.notifications =>
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      Routes.member => _memberRoute(settings),
      _ => null,
    };
  }

  static Route<dynamic>? _memberRoute(RouteSettings settings) {
    final uid = settings.arguments;
    if (uid is! String || uid.isEmpty) return null;
    return MaterialPageRoute(builder: (_) => MemberScreen(uid: uid));
  }
}
