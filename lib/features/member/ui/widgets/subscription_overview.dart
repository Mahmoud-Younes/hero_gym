import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/service/subscription_cache.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/features/member/domain/usecases/show_subscription.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';
import 'package:hero_gym/features/member/ui/claim_member_screen.dart';
import 'package:hero_gym/features/member/ui/widgets/subscription_content.dart';

class SubscriptionOverview extends StatelessWidget {
  final Future<void> Function(BuildContext context, String memberId) onSubmit;
  final void Function(BuildContext context) onRetry;
  final bool submitting;
  final bool done;

  const SubscriptionOverview({
    super.key,
    required this.onSubmit,
    required this.onRetry,
    required this.submitting,
    required this.done,
  });

  Widget _content({
    required BuildContext context,
    required SubscriptionView view,
    required bool fromCache,
  }) {
    return SubscriptionContent(
      view: view,
      fromCache: fromCache,
      onSubmit: onSubmit,
      onRetry: onRetry,
      submitting: submitting,
      done: done,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state.status == SubscriptionStatus.initial ||
            state.status == SubscriptionStatus.loading) {
          return GymStateView.loading();
        }

        if (state.status == SubscriptionStatus.error) {
          return FutureBuilder(
            future: sl<SubscriptionCache>().read(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return GymStateView.loading();
              }
              final cached = snapshot.data;
              if (cached != null && cached.member != null) {
                return _content(
                  context: context,
                  view: cached,
                  fromCache: true,
                );
              }
              return GymStateView.error(
                message: 'لم نتمكن من تحميل اشتراكك',
                onRetry: () => onRetry(context),
              );
            },
          );
        }

        final view = state.view;
        if (view == null || view.member == null) {
          return GymStateView.empty(
            message: 'لا يوجد سجل مرتبط بهذا الحساب',
            detail: 'اربط حسابك برقم العضو الورقي لمتابعة اشتراكك.',
            actionLabel: 'ربط الحساب بالسجل الورقي',
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ClaimMemberScreen()),
            ),
          );
        }

        return _content(context: context, view: view, fromCache: false);
      },
    );
  }
}
