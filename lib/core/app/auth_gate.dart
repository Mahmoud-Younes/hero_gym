import 'package:flutter/material.dart';

import 'package:hero_gym/core/firebase/auth_repo.dart';
import 'package:hero_gym/features/login/ui/login_screen.dart';
import 'package:hero_gym/features/member/ui/member_screen.dart';
import 'package:hero_gym/core/di/injection_container.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: sl<AuthRepository>().authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }
        final uid = snapshot.data;
        final home = uid == null
            ? const LoginScreen()
            : MemberScreen(uid: uid);
        return MaterialApp(home: home);
      },
    );
  }
}
