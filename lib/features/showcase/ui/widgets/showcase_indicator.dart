import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

/// نقاط التنقل بين صفحات العرض.
class ShowcaseIndicator extends StatelessWidget {
  final int count;
  final int index;

  const ShowcaseIndicator({
    super.key,
    required this.count,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: GymTokens.motionMedium,
            margin: const EdgeInsets.symmetric(horizontal: GymTokens.spaceXs),
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline,
              borderRadius: BorderRadius.circular(GymTokens.radiusSm),
            ),
          ),
      ],
    );
  }
}
