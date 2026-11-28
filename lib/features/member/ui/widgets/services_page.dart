import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';
import 'package:hero_gym/features/member/ui/widgets/service_list.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state.status == SubscriptionStatus.loading ||
            state.status == SubscriptionStatus.initial) {
          return GymStateView.loading(message: 'جاري تحميل الخدمات...');
        }
        if (state.status == SubscriptionStatus.error) {
          return GymStateView.empty(message: 'الخدمات غير متاحة حالياً');
        }
        return ListView(
          padding: const EdgeInsets.all(GymTokens.spaceLg),
          children: [ServiceList(services: state.view?.services ?? const [])],
        );
      },
    );
  }
}
