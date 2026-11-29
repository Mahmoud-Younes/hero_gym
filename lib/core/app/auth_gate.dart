import 'dart:async';

import 'package:flutter/material.dart';

import 'package:hero_gym/core/routing/app_router.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/service/push_notification/push_navigation.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/admin/ui/admin_screen.dart';
import 'package:hero_gym/features/login/ui/login_screen.dart';
import 'package:hero_gym/features/login/ui/verify_email_screen.dart';
import 'package:hero_gym/features/member/ui/member_screen.dart';

/// بوابة الدور: الإدارة والعضو في نفس تطبيق أندرويد.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  String? _uid;
  bool _checkingAuth = true;
  Future<String?>? _roleFuture;
  StreamSubscription<String?>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = sl<AuthRepository>().authStateChanges().listen((uid) {
      _roleFuture = null;
      setState(() {
        _uid = uid;
        _checkingAuth = false;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => PushNavigation.flushPending(),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_checkingAuth) {
      return _app(
        const Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    final uid = _uid;
    if (uid == null) return _app(const LoginScreen());

    return FutureBuilder<String?>(
      future: _roleFuture ??= sl<AuthRepository>().currentRole(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _app(
            const Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }
        final auth = sl<AuthRepository>();
        final Widget home;
        if (!auth.isEmailVerified()) {
          home = VerifyEmailScreen(
            onVerified: () => setState(() => _roleFuture = null),
          );
        } else if (snapshot.data == 'admin') {
          home = const AdminScreen();
        } else {
          home = MemberScreen(uid: uid);
        }
        return _app(home);
      },
    );
  }

  Widget _app(Widget home) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hero Gym',
      theme: GymTheme.light,
      darkTheme: GymTheme.dark,
      themeMode: ThemeMode.system,
      navigatorKey: sl<GlobalKey<NavigatorState>>(),
      locale: const Locale('ar'),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: home,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
