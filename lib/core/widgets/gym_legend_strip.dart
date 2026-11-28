import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

/// شريط وسيلة يشرح ألوان اللوحة؛ اللون وحده لا يُستخدم للمعنى.
class GymLegendStrip extends StatelessWidget {
  const GymLegendStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = <(GymTone, String)>[
      (GymTone.action, 'إجراء مطلوب'),
      (GymTone.verified, 'متحقق'),
      (GymTone.expired, 'منتهي'),
    ];

    return Wrap(
      spacing: GymTokens.spaceLg,
      runSpacing: GymTokens.spaceSm,
      children: [
        for (final (tone, label) in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: tone.color(context),
                  borderRadius: BorderRadius.circular(GymTokens.spaceXs),
                ),
              ),
              const SizedBox(width: GymTokens.spaceSm),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
