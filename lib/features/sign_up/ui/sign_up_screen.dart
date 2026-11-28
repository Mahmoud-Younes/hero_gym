import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/features/sign_up/logic/sign_up_cubit.dart';
import 'package:hero_gym/features/sign_up/ui/widgets/sign_up_bloc_listener.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SignUpCubit>(),
      child: const SignUpView(),
    );
  }
}

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء حساب')),
      body: SafeArea(
        child: BlocBuilder<SignUpCubit, SignUpState>(
          builder: (context, state) {
            if (state.status == SignUpStatus.loading) {
              return GymStateView.loading(message: 'جاري إنشاء الحساب...');
            }
            return ListView(
              padding: const EdgeInsets.all(GymTokens.spaceLg),
              children: [
                Text(
                  'حساب جديد',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: GymTokens.spaceXl),
                TextField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: 'الإيميل'),
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  onChanged: context.read<SignUpCubit>().emailChanged,
                ),
                const SizedBox(height: GymTokens.spaceMd),
                TextField(
                  controller: _password,
                  decoration: InputDecoration(
                    labelText: 'كلمة المرور',
                    suffixIcon: IconButton(
                      tooltip: _obscure ? 'إظهار' : 'إخفاء',
                      icon: Icon(
                        _obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  obscureText: _obscure,
                  onChanged: context.read<SignUpCubit>().passwordChanged,
                ),
                const SizedBox(height: GymTokens.spaceMd),
                TextField(
                  controller: _confirm,
                  decoration: const InputDecoration(
                    labelText: 'تأكيد كلمة المرور',
                  ),
                  obscureText: _obscure,
                  onChanged: context.read<SignUpCubit>().confirmChanged,
                ),
                const SizedBox(height: GymTokens.spaceLg),
                FilledButton(
                  onPressed: context.read<SignUpCubit>().signUp,
                  child: const Text('إنشاء حساب'),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('لدي حساب بالفعل، دخول'),
                  ),
                ),
                const SignUpBlocListener(),
              ],
            );
          },
        ),
      ),
    );
  }
}
