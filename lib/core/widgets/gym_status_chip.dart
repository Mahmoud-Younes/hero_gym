import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

/// وسيلة حالة صغيرة: اللون لا يحمل المعنى وحده، النص والأيقونة معه.
class GymStatusChip extends StatelessWidget {
  final String label;
  final GymTone tone;
  final IconData? icon;

  const GymStatusChip({
    super.key,
    required this.label,
    this.tone = GymTone.neutral,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final color = tone.color(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: const EdgeInsets.symmetric(
        horizontal: GymTokens.spaceMd,
        vertical: GymTokens.spaceSm - 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(GymTokens.radiusSm),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: color),
            const SizedBox(width: GymTokens.spaceSm),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
