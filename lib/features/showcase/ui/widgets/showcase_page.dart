import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/showcase/data/showcase_pages.dart';

/// صف واحد من قصة العرض: أيقونة كبيرة، عنوان، نص، ودليل سطر واحد.
class ShowcasePage extends StatelessWidget {
  final ShowcasePageData data;

  const ShowcasePage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GymTokens.spaceLg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: theme.colorScheme.primary, width: 2),
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
            ),
            alignment: Alignment.center,
            child: Icon(data.icon, size: 52, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: GymTokens.spaceXl),
          Text(
            data.kicker,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: GymTokens.spaceSm),
          Text(data.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: GymTokens.spaceMd),
          Text(
            data.body,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: GymTokens.spaceXl),
          GymStatusChip(
            label: data.proof,
            tone: GymTone.neutral,
            icon: Icons.fact_check_outlined,
          ),
        ],
      ),
    );
  }
}
