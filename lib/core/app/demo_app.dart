import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/routing/demo_router.dart';
import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/login/data/repos/mock_auth_repo.dart';
import 'package:hero_gym/features/showcase/ui/showcase_screen.dart';

/// غلاف التطبيق في وضع العرض: نفس التصميم، بيانات وهمية، وشارة للعودة للرئيسية.
class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hero Gym · عرض تجريبي',
      theme: GymTheme.light,
      darkTheme: GymTheme.dark,
      themeMode: ThemeMode.system,
      navigatorKey: sl<GlobalKey<NavigatorState>>(),
      locale: const Locale('ar'),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: [child ?? const SizedBox.shrink(), const DemoReturnBadge()],
        ),
      ),
      home: const ShowcaseScreen(),
      onGenerateRoute: DemoRouter.generateRoute,
    );
  }
}

class DemoReturnBadge extends StatefulWidget {
  const DemoReturnBadge({super.key});

  @override
  State<DemoReturnBadge> createState() => _DemoReturnBadgeState();
}

class _DemoReturnBadgeState extends State<DemoReturnBadge> {
  String get _role => sl<MockAuthRepository>().isSignedIn
      ? (sl<MockAuthRepository>().role == 'admin' ? 'الإدارة' : 'العضو')
      : 'الرئيسية';

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 76,
      right: GymTokens.spaceMd,
      child: GestureDetector(
        onTap: () {
          setState(() {});
          Navigator.of(context).pushNamedAndRemoveUntil(
            Routes.demoHome,
            (_) => true,
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: GymTokens.spaceMd,
            vertical: GymTokens.spaceXs,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(GymTokens.radiusSm),
          ),
          child: Text(
            'عرض · $_role',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
