import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/sign_up/logic/sign_up_cubit.dart';

class SignUpBlocListener extends StatelessWidget {
  const SignUpBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (previous, current) =>
          current.status == SignUpStatus.success ||
          (current.status == SignUpStatus.error && current.error != null),
      listener: (context, state) {
        if (state.status == SignUpStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم إنشاء الحساب. تحقق من إيميلك ثم سجّل الدخول.'),
            ),
          );
          Navigator.of(context).pop();
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذّر إنشاء الحساب. راجع الإيميل وكلمة المرور.'),
          ),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
