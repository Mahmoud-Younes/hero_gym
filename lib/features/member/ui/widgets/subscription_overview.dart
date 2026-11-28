import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/helpers/app_date.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_action_slot.dart';
import 'package:hero_gym/core/widgets/gym_legend_strip.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/core/widgets/gym_value_headline.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';
import 'package:hero_gym/features/member/ui/claim_member_screen.dart';
import 'package:hero_gym/features/member/ui/widgets/action_status_strip.dart';
import 'package:hero_gym/features/member/ui/widgets/action_slot_config.dart';

class SubscriptionOverview extends StatelessWidget {
  final Future<void> Function(BuildContext context, String memberId) onSubmit;
  final void Function(BuildContext context) onRetry;
  final bool submitting;
  final bool done;

  const SubscriptionOverview({
    super.key,
    required this.onSubmit,
    required this.onRetry,
    required this.submitting,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state.status == SubscriptionStatus.initial ||
            state.status == SubscriptionStatus.loading) {
          return GymStateView.loading();
        }
        if (state.status == SubscriptionStatus.error) {
          return GymStateView.error(
            message: 'لم نتمكن من تحميل اشتراكك',
            onRetry: () => onRetry(context),
          );
        }

        final view = state.view;
        if (view == null || view.member == null) {
          return GymStateView.empty(
            message: 'لا يوجد سجل مرتبط بهذا الحساب',
            detail: 'اربط حسابك برقم العضو الورقي لمتابعة اشتراكك.',
            actionLabel: 'ربط الحساب بالسجل الورقي',
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ClaimMemberScreen()),
            ),
          );
        }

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
              GymValueHeadline(
                days: sub?.daysRemaining ?? 0,
                planLabel: sub?.planType ?? 'غير محدد',
                asOf: sub?.asOf,
                stale: stale,
              ),
              const SizedBox(height: GymTokens.spaceLg),
              Wrap(
                spacing: GymTokens.spaceSm,
                runSpacing: GymTokens.spaceSm,
                children: [
                  GymStatusChip(
                    label: member.isVerified ? 'متحقق منه' : 'لم يتحقق بعد',
                    tone: member.isVerified
                        ? GymTone.verified
                        : GymTone.expired,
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
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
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
      },
    );
  }
}
