import 'package:flutter/material.dart';

import 'package:hero_gym/core/helpers/app_date.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';

/// صف إشعار واحد: اللون لا يحمل المعنى وحده، هناك أيقونة ونص.
class NotificationItem extends StatelessWidget {
  final NotificationEvent event;
  final VoidCallback onTap;

  const NotificationItem({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reviewed = event.target == 'action_reviewed';
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: reviewed
            ? theme.colorScheme.primary.withValues(alpha: 0.16)
            : theme.colorScheme.surfaceContainerHighest,
        child: Icon(
          reviewed ? Icons.fact_check_outlined : Icons.notifications_none,
          color: reviewed ? theme.colorScheme.primary : null,
        ),
      ),
      title: Text(
        event.title.isEmpty ? 'إشعار من Hero Gym' : event.title,
        style: theme.textTheme.titleMedium,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: GymTokens.spaceXs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(event.body),
            const SizedBox(height: GymTokens.spaceSm),
            Row(
              children: [
                GymStatusChip(
                  label: reviewed ? 'رد الإدارة' : 'تحديث',
                  tone: reviewed ? GymTone.action : GymTone.neutral,
                ),
                const SizedBox(width: GymTokens.spaceSm),
                Text(
                  AppDate.dmy(event.createdAt),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      trailing: event.isSeen
          ? null
          : Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                shape: BoxShape.circle,
              ),
            ),
    );
  }
}
