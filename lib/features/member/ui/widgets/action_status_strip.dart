import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/domain/usecases/watch_member_actions.dart';

/// حالة آخر إجراء للمعضو: الجديد/قيد المراجعة/تم/مرفوض.
class ActionStatusStrip extends StatelessWidget {
  final String memberId;

  const ActionStatusStrip({super.key, required this.memberId});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ActionRequest>>(
      stream: sl<WatchMemberActions>()(memberId),
      builder: (context, snapshot) {
        final actions = snapshot.data;
        if (actions == null || actions.isEmpty) return const SizedBox.shrink();
        final latest = actions.first;
        final tone = _toneFor(latest.status);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'آخر إجراء:',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: GymTokens.spaceSm),
                GymStatusChip(label: latest.status, tone: tone),
              ],
            ),
            if (latest.status == 'مرفوض' && latest.reviewNote != null) ...[
              const SizedBox(height: GymTokens.spaceSm),
              Text(
                'السبب: ${latest.reviewNote}. راجع الإدارة للخطوة التالية.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        );
      },
    );
  }

  GymTone _toneFor(String status) {
    return switch (status) {
      'تم التنفيذ' || 'مكتمل' => GymTone.verified,
      'مرفوض' => GymTone.expired,
      _ => GymTone.action,
    };
  }
}
