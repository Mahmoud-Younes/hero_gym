import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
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

  Future<void> _forgotPassword(BuildContext context) async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('إعادة تعيين كلمة المرور'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'الإيميل'),
          keyboardType: TextInputType.emailAddress,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
    if (confirmed != true || controller.text.trim().isEmpty) return;
    try {
      await sl<AuthRepository>().sendPasswordReset(controller.text);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أرسلنا رابط إعادة التعيين إلى إيميلك')),
      );
    } catch (_) {
      // Boundary: keep the result visible without leaking the technical error.
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تعذّر الإرسال. تحقق من الإيميل وحاول مرة أخرى.'),
        ),
      );
    }
  }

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
                const SizedBox(height: GymTokens.spaceSm),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => _forgotPassword(context),
                    child: const Text('نسيت كلمة المرور؟'),
                  ),
                ),
                const SizedBox(height: GymTokens.spaceMd),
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
