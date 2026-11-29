import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/notifications/logic/notifications_cubit.dart';
import 'package:hero_gym/features/notifications/ui/widgets/notification_item.dart';

/// صندوق إشعارات العضو: ردود الإدارة وتحديثات الحالة.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NotificationsCubit>()..start(),
      child: const NotificationsView(),
    );
  }
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات')),
      body: BlocBuilder<NotificationsCubit, List<NotificationEvent>>(
        builder: (context, events) {
          if (events.isEmpty) {
            return GymStateView.empty(
              message: 'لا توجد إشعارات بعد',
              detail: 'ستظهر هنا ردود الإدارة على طلباتك.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(GymTokens.spaceLg),
            itemCount: events.length,
            separatorBuilder: (_, _) => const Divider(height: GymTokens.stroke),
            itemBuilder: (context, index) {
              final event = events[index];
              return NotificationItem(
                event: event,
                onTap: () => context.read<NotificationsCubit>().open(event),
              );
            },
          );
        },
      ),
    );
  }
}
