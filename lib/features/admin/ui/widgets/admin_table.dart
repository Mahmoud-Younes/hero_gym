import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

/// جدول كثيف للإدارة. صف واحد فقط يُضاء: أول عضو يحتاج تدخلاً.
class AdminTable extends StatelessWidget {
  final List<Member> members;
  final List<Subscription> subscriptions;
  final ValueChanged<Member> onMemberTap;

  const AdminTable({
    super.key,
    required this.members,
    required this.subscriptions,
    required this.onMemberTap,
  });

  Subscription? subscriptionFor(String memberId) {
    for (final subscription in subscriptions) {
      if (subscription.memberId == memberId) return subscription;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String? litMemberId;
    for (final member in members) {
      final subscription = subscriptionFor(member.id);
      if (!member.isVerified || subscription == null || subscription.expired) {
        litMemberId = member.id;
        break;
      }
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStatePropertyAll<Color>(
          theme.colorScheme.surfaceContainerHighest,
        ),
        columns: [
          DataColumn(label: Text('العضو', style: theme.textTheme.labelMedium)),
          DataColumn(
            label: Text('الاشتراك', style: theme.textTheme.labelMedium),
          ),
          DataColumn(label: Text('الأيام', style: theme.textTheme.labelMedium)),
          DataColumn(label: Text('الحالة', style: theme.textTheme.labelMedium)),
        ],
        rows: [
          for (final member in members)
            DataRow(
              color: member.id == litMemberId
                  ? WidgetStatePropertyAll<Color>(
                      theme.colorScheme.primary.withValues(alpha: 0.16),
                    )
                  : null,
              cells: [
                DataCell(
                  Text(member.name.isEmpty ? member.paperNumber : member.name),
                ),
                DataCell(Text(subscriptionFor(member.id)?.planType ?? '—')),
                DataCell(
                  Text('${subscriptionFor(member.id)?.daysRemaining ?? 0}'),
                ),
                DataCell(
                  GymStatusChip(
                    label: !member.isVerified
                        ? 'لم يتحقق'
                        : subscriptionFor(member.id) == null
                        ? 'بلا اشتراك'
                        : subscriptionFor(member.id)!.expired
                        ? 'منتهي'
                        : 'متحقق',
                    tone:
                        !member.isVerified ||
                            subscriptionFor(member.id) == null ||
                            subscriptionFor(member.id)!.expired
                        ? GymTone.expired
                        : GymTone.verified,
                  ),
                ),
              ],
              onSelectChanged: (_) => onMemberTap(member),
            ),
        ],
      ),
    );
  }
}
