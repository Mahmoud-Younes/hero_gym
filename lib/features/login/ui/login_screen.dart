import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/features/login/logic/login_cubit.dart';
import 'package:hero_gym/features/login/ui/widgets/email_and_password.dart';
import 'package:hero_gym/features/login/ui/widgets/login_bloc_listener.dart';
import 'package:hero_gym/features/sign_up/ui/sign_up_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LoginCubit>(),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: SafeArea(
        child: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            if (state.status == LoginStatus.loading) {
              return GymStateView.loading(message: 'جاري تسجيل الدخول...');
            }
            return ListView(
              padding: const EdgeInsets.all(GymTokens.spaceLg),
              children: [
                Text(
                  'مرحباً بعودتك',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: GymTokens.spaceSm),
                Text(
                  'سجّل الدخول لمتابعة اشتراكك وتنفيذ إجراءاتك.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: GymTokens.spaceXl),
                const EmailAndPassword(),
                const SizedBox(height: GymTokens.spaceLg),
                FilledButton(
                  onPressed: context.read<LoginCubit>().signIn,
                  child: const Text('دخول'),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    ),
                    child: const Text('إنشاء حساب جديد'),
                  ),
                ),
                const LoginBlocListener(),
              ],
            );
          },
        ),
      ),
    );
  }
}
