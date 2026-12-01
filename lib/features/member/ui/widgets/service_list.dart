import 'package:flutter/material.dart';

import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/member/data/models/service.dart';

class ServiceList extends StatelessWidget {
  final List<Service> services;

  const ServiceList({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) {
      return GymStateView.empty(
        message: 'لا توجد خدمات متاحة حالياً',
        detail: 'راجع الإدارة لمعرفة الخدمات الجديدة.',
      );
    }

    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الخدمات المتاحة', style: theme.textTheme.titleLarge),
        const SizedBox(height: GymTokens.spaceMd),
        for (final service in services) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: GymTokens.spaceMd),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.local_activity_outlined,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: GymTokens.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(service.name, style: theme.textTheme.titleMedium),
                      const SizedBox(height: GymTokens.spaceXs),
                      Text(
                        service.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: GymTokens.spaceLg),
        ],
      ],
    );
  }
}
