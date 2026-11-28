import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/login/logic/login_cubit.dart';

/// يستمع لحالات الدخول منفرداً، فتبقى الشاشة مسؤولة عن التخطيط فقط.
class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current.status == LoginStatus.error && current.error != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذّر تسجيل الدخول. تحقق من الإيميل وكلمة المرور.'),
          ),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
