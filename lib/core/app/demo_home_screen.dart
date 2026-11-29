import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/login/data/repos/mock_auth_repo.dart';

/// بوابة بسيطة لوضع العرض: تختار جانب العضو أو جانب الإدارة.
class DemoHomeScreen extends StatelessWidget {
  const DemoHomeScreen({super.key});

  Future<void> _enter(BuildContext context, String role) async {
    sl<MockAuthRepository>().switchRole(role);
    if (!context.mounted) return;
    if (role == 'admin') {
      Navigator.of(context).pushNamed(Routes.admin);
    } else {
      Navigator.of(context).pushNamed(Routes.member, arguments: 'demo-member');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Gym · عرض تجريبي')),
      body: ListView(
        padding: const EdgeInsets.all(GymTokens.spaceLg),
        children: [
          const GymStatusChip(label: 'بيانات وهمية · لا يوجد Firebase', tone: GymTone.action),
          const SizedBox(height: GymTokens.spaceLg),
          Text(
            'اختر طريقة العرض',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: GymTokens.spaceMd),
          Text(
            'كل الأرقام والأسماء في هذا العرض وهمية. التعديلات تبقى داخل الجلسة فقط.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: GymTokens.spaceXl),
          _roleCard(
            context: context,
            icon: Icons.credit_card_outlined,
            title: 'دخول العضو',
            detail: 'اشتراك واحد، إجراء واحد قابل للتتبع، وخدمات واضحة.',
            onTap: () => _enter(context, 'member'),
          ),
          const SizedBox(height: GymTokens.spaceMd),
          _roleCard(
            context: context,
            icon: Icons.dashboard_outlined,
            title: 'دخول الإدارة',
            detail: 'لوحة حية بالأعضاء والطلبات، مع سجل تغييرات بالسبب.',
            onTap: () => _enter(context, 'admin'),
          ),
        ],
      ),
    );
  }

  Widget _roleCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String detail,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(GymTokens.radiusMd),
        side: BorderSide(color: theme.colorScheme.primary, width: GymTokens.stroke),
      ),
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title, style: theme.textTheme.titleMedium),
      subtitle: Text(detail),
      trailing: const Icon(Icons.arrow_back_ios_new),
      onTap: onTap,
    );
  }
}
