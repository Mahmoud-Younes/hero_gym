import 'package:flutter/material.dart';

import 'package:hero_gym/core/helpers/app_date.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_action_slot.dart';
import 'package:hero_gym/core/widgets/gym_legend_strip.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/core/widgets/gym_value_headline.dart';
import 'package:hero_gym/features/member/domain/usecases/show_subscription.dart';
import 'package:hero_gym/features/member/ui/widgets/action_slot_config.dart';
import 'package:hero_gym/features/member/ui/widgets/action_status_strip.dart';

class SubscriptionContent extends StatelessWidget {
  final SubscriptionView view;
  final bool fromCache;
  final Future<void> Function(BuildContext context, String memberId) onSubmit;
  final void Function(BuildContext context) onRetry;
  final bool submitting;
  final bool done;

  const SubscriptionContent({
    super.key,
    required this.view,
    required this.fromCache,
    required this.onSubmit,
    required this.onRetry,
    required this.submitting,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sub = view.subscription;
    final member = view.member!;
    final stale =
        sub != null &&
        sub.asOf != null &&
        DateTime.now().difference(sub.asOf!) > const Duration(hours: 24);

    return RefreshIndicator(
      onRefresh: () async => onRetry(context),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          GymTokens.spaceLg,
          GymTokens.spaceLg,
          GymTokens.spaceLg,
          GymTokens.spaceXxl,
        ),
        children: [
          if (fromCache)
            const GymStatusChip(
              label: 'عرض من بيانات محفوظة · قد تكون قديمة',
              tone: GymTone.expired,
              icon: Icons.cloud_off,
            ),
          if (fromCache) const SizedBox(height: GymTokens.spaceLg),
          GymValueHeadline(
            days: sub?.daysRemaining ?? 0,
            planLabel: sub?.planType ?? 'غير محدد',
            asOf: sub?.asOf,
            stale: stale || fromCache,
          ),
          const SizedBox(height: GymTokens.spaceLg),
          Wrap(
            spacing: GymTokens.spaceSm,
            runSpacing: GymTokens.spaceSm,
            children: [
              GymStatusChip(
                label: member.isVerified ? 'متحقق منه' : 'لم يتحقق بعد',
                tone: member.isVerified ? GymTone.verified : GymTone.expired,
                icon: member.isVerified
                    ? Icons.verified
                    : Icons.pending_actions,
              ),
              GymStatusChip(
                label: sub == null ? 'لا يوجد اشتراك' : 'اشتراك نشط',
                tone: sub == null ? GymTone.expired : GymTone.neutral,
                icon: sub == null ? Icons.block : Icons.card_membership,
              ),
            ],
          ),
          if (sub?.endDate != null) ...[
            const SizedBox(height: GymTokens.spaceMd),
            Text(
              'ينتهي في ${AppDate.dmy(sub!.endDate)}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: GymTokens.spaceXl),
          GymActionSlot(
            label: kActionSlot.label,
            hint: kActionSlot.hint,
            icon: kActionSlot.icon,
            state: done
                ? GymActionState.done
                : submitting
                ? GymActionState.submitting
                : GymActionState.idle,
            onPressed: () => onSubmit(context, member.id),
          ),
          const SizedBox(height: GymTokens.spaceMd),
          ActionStatusStrip(memberId: member.id),
          const SizedBox(height: GymTokens.spaceXl),
          const Divider(),
          const SizedBox(height: GymTokens.spaceMd),
          const GymLegendStrip(),
        ],
      ),
    );
  }
}
