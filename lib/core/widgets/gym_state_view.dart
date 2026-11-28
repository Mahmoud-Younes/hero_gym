import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

/// حالات التحميل والخطأ والفراغ بلغة المستخدم، مع طريق للخروج.
class GymStateView extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? detail;
  final String? retryLabel;
  final VoidCallback? onRetry;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool loading;

  const GymStateView._({
    super.key,
    required this.icon,
    required this.message,
    this.detail,
    this.retryLabel,
    this.onRetry,
    this.actionLabel,
    this.onAction,
    this.loading = false,
  });

  factory GymStateView.loading({
    Key? key,
    String message = 'جاري تحميل اشتراكك...',
  }) {
    return GymStateView._(
      key: key,
      icon: Icons.hourglass_top,
      message: message,
      loading: true,
    );
  }

  factory GymStateView.error({
    Key? key,
    required String message,
    VoidCallback? onRetry,
  }) => GymStateView._(
    key: key,
    icon: Icons.cloud_off,
    message: message,
    detail: 'تأكد من الاتصال ثم حاول مرة أخرى. بياناتك محفوظة.',
    retryLabel: 'إعادة المحاولة',
    onRetry: onRetry,
  );

  factory GymStateView.empty({
    Key? key,
    String message = 'لا توجد بيانات لعرضها بعد',
    String? detail,
    String? actionLabel,
    VoidCallback? onAction,
  }) => GymStateView._(
    key: key,
    icon: Icons.inventory_2_outlined,
    message: message,
    detail: detail ?? 'راجع الإدارة لتأكيد بياناتك.',
    actionLabel: actionLabel,
    onAction: onAction,
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GymTokens.spaceXl),
        child: Semantics(
          container: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: loading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: theme.colorScheme.primary,
                        ),
                      )
                    : Icon(icon, color: theme.colorScheme.primary, size: 26),
              ),
              const SizedBox(height: GymTokens.spaceLg),
              Text(
                message,
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (detail != null) ...[
                const SizedBox(height: GymTokens.spaceSm),
                Text(
                  detail!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              if (onRetry != null) ...[
                const SizedBox(height: GymTokens.spaceLg),
                FilledButton(
                  onPressed: onRetry,
                  child: Text(retryLabel ?? 'إعادة المحاولة'),
                ),
              ],
              if (onAction != null) ...[
                const SizedBox(height: GymTokens.spaceSm),
                TextButton(
                  onPressed: onAction,
                  child: Text(actionLabel ?? 'متابعة'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
