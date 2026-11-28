import 'package:flutter/material.dart';

import 'package:hero_gym/core/helpers/app_date.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';

String _typeLabel(String type) {
  return switch (type) {
    'request' => 'طلب خدمة',
    'booking' => 'حجز',
    'renewal' => 'تجديد',
    _ => type,
  };
}

class ActionQueue extends StatelessWidget {
  final List<ActionRequest> actions;
  final ValueChanged<ActionRequest> onReview;

  const ActionQueue({super.key, required this.actions, required this.onReview});

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(GymTokens.spaceLg),
        child: Text('لا توجد إجراءات في هذا العرض'),
      );
    }

    final theme = Theme.of(context);
    final firstPending = actions.indexWhere(
      (action) => action.status == 'جديد',
    );

    return Column(
      children: [
        for (var index = 0; index < actions.length; index++) ...[
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: GymTokens.spaceMd,
            ),
            shape: index == firstPending
                ? RoundedRectangleBorder(
                    side: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(GymTokens.radiusMd),
                  )
                : null,
            tileColor: index == firstPending
                ? theme.colorScheme.primary.withValues(alpha: 0.16)
                : null,
            title: Text(_typeLabel(actions[index].type)),
            subtitle: Text(
              '${AppDate.dmy(actions[index].createdAt)} · ${actions[index].memberId}',
            ),
            trailing: GymStatusChip(
              label: actions[index].status,
              tone: actions[index].status == 'جديد'
                  ? GymTone.action
                  : actions[index].status == 'مرفوض'
                  ? GymTone.expired
                  : GymTone.verified,
            ),
            onTap: () => onReview(actions[index]),
          ),
          const Divider(height: GymTokens.spaceLg),
        ],
      ],
    );
  }
}
