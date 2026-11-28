import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

enum GymActionState { idle, submitting, done, locked }

/// الحركة التوقيعية: صف واحد مضاء في لوحة ساكنة.
/// يُهيّأ لاحقاً كطلب أو حجز أو تجديد دون إعادة رسم الشاشة.
class GymActionSlot extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final GymActionState state;
  final VoidCallback? onPressed;

  const GymActionSlot({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    this.state = GymActionState.idle,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final action = theme.colorScheme.primary;
    final enabled = state == GymActionState.idle && onPressed != null;

    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      label: '$label. $hint',
      child: AnimatedContainer(
        duration: GymTokens.motionMedium,
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(GymTokens.spaceLg),
        decoration: BoxDecoration(
          color: action.withValues(
            alpha: state == GymActionState.locked ? 0.06 : 0.16,
          ),
          borderRadius: BorderRadius.circular(GymTokens.radiusMd),
          border: Border.all(
            color: action.withValues(
              alpha: state == GymActionState.locked ? 0.3 : 1,
            ),
            width: enabled ? 2 : GymTokens.stroke,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: action, width: 2),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 20, color: action),
            ),
            const SizedBox(width: GymTokens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.titleMedium),
                  const SizedBox(height: GymTokens.spaceXs),
                  Text(
                    hint,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: GymTokens.spaceMd),
            FilledButton(
              onPressed: enabled ? onPressed : null,
              child: switch (state) {
                GymActionState.submitting => SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                GymActionState.done => const Text('تم'),
                _ => const Text('تأكيد'),
              },
            ),
          ],
        ),
      ),
    );
  }
}
