import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/member/logic/notification_cubit.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';

/// يستمع لحالة الاشتراك: رسائل الخطأ وجدولة التذكير، منفرداً عن التخطيط.
class MemberBlocListener extends StatelessWidget {
  const MemberBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SubscriptionCubit, SubscriptionState>(
      listenWhen: (previous, current) =>
          (current.status == SubscriptionStatus.error &&
              current.error != null) ||
          current.status == SubscriptionStatus.loaded,
      listener: (context, state) {
        if (state.status == SubscriptionStatus.error && state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تعذّر تحميل بياناتك. تحقق من الاتصال.'),
            ),
          );
        }
        if (state.status == SubscriptionStatus.loaded) {
          context.read<NotificationCubit>().scheduleReminder(
            state.view?.subscription?.endDate,
          );
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
