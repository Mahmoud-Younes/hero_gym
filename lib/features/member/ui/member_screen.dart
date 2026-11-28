import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/injection_container.dart';
import 'package:hero_gym/core/firebase/auth_repo.dart';
import 'package:hero_gym/features/member/domain/usecases/execute_action.dart';
import 'package:hero_gym/features/member/domain/usecases/log_value_event.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';
import 'package:hero_gym/features/member/ui/widgets/service_list.dart';
import 'package:hero_gym/features/member/ui/widgets/subscription_card.dart';

class MemberScreen extends StatelessWidget {
  final String uid;

  const MemberScreen({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SubscriptionCubit>()..watch(uid),
      child: const MemberView(),
    );
  }
}

class MemberView extends StatelessWidget {
  const MemberView({super.key});

  Future<void> _runAction(BuildContext context, MemberActionType type) async {
    final state = context.read<SubscriptionCubit>().state;
    final memberId = state.view?.member?.id;
    if (memberId == null) {
      _showMessage(context, 'لا يمكن تنفيذ الإجراء قبل تأكيد بيانات العضو');
      return;
    }
    try {
      await sl<ExecuteAction>()(
        memberId: memberId,
        type: type,
        note: 'من شاشة العضو',
      );
      await sl<LogValueEvent>()(
        memberId: memberId,
        event: 'action_submitted',
        detail: type.name,
      );
      if (!context.mounted) return;
      _showMessage(context, 'تم إرسال الطلب');
    } catch (error) {
      if (!context.mounted) return;
      _showMessage(context, 'تعذر إرسال الطلب: $error');
    }
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اشتراكي')),
      body: BlocConsumer<SubscriptionCubit, SubscriptionState>(
        listener: (context, state) {
          if (state.status == SubscriptionStatus.error && state.error != null) {
            _showMessage(context, state.error!);
          }
        },
        builder: (context, state) {
          if (state.status == SubscriptionStatus.initial ||
              state.status == SubscriptionStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == SubscriptionStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.error ?? 'حدث خطأ'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      final uid = sl<AuthRepository>().currentUid();
                      if (uid != null) {
                        context.read<SubscriptionCubit>().watch(uid);
                      }
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          }

          final view = state.view;
          if (view == null) {
            return const Center(child: Text('لا توجد بيانات'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              final uid = sl<AuthRepository>().currentUid();
              if (uid != null) context.read<SubscriptionCubit>().watch(uid);
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SubscriptionCard(member: view.member, subscription: view.subscription),
                const SizedBox(height: 16),
                ServiceList(services: view.services),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () => _runAction(context, MemberActionType.request),
                      child: const Text('طلب خدمة'),
                    ),
                    ElevatedButton(
                      onPressed: () => _runAction(context, MemberActionType.booking),
                      child: const Text('حجز'),
                    ),
                    ElevatedButton(
                      onPressed: () => _runAction(context, MemberActionType.renewal),
                      child: const Text('تجديد'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
