import 'package:flutter/material.dart';

import 'package:hero_gym/core/helpers/app_date.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';

/// الرقم هو العنوان. الوسم تحته لا فوقه.
class GymValueHeadline extends StatelessWidget {
  final int days;
  final String planLabel;
  final DateTime? asOf;
  final bool stale;

  const GymValueHeadline({
    super.key,
    required this.days,
    required this.planLabel,
    this.asOf,
    this.stale = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final updated =
        'آخر تحديث ${AppDate.dmy(asOf)} '
        '${AppDate.time(asOf)}';

    return Semantics(
      container: true,
      label: 'الأيام المتبقية $days يوم. اشتراك $planLabel. $updated.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$days',
            style: theme.textTheme.displayLarge?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
              color: stale ? theme.colorScheme.onSurfaceVariant : null,
            ),
          ),
          const SizedBox(height: GymTokens.spaceSm),
          Row(
            children: [
              Text('يوم متبقية', style: theme.textTheme.titleMedium),
              const SizedBox(width: GymTokens.spaceMd),
              if (stale)
                const GymStatusChip(
                  label: 'بيانات غير محدّثة',
                  tone: GymTone.expired,
                  icon: Icons.history_toggle_off,
                ),
            ],
          ),
          const SizedBox(height: GymTokens.spaceMd),
          Text(
            'اشتراك $planLabel · $updated',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
