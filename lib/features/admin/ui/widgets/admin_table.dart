import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/admin/data/models/admin_member.dart';

/// لوحة كثيفة للإدارة: صف واحد مضاء هو العمل المطلوب الآن.
class AdminTable extends StatelessWidget {
  final List<AdminMember> rows;
  final ValueChanged<AdminMember> onRowTap;

  const AdminTable({super.key, required this.rows, required this.onRowTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
          for (final row in rows)
            DataRow(
              color: row.needsAction
                  ? WidgetStatePropertyAll<Color>(
                      theme.colorScheme.primary.withValues(alpha: 0.16),
                    )
                  : null,
              cells: [
                DataCell(Text(row.name)),
                DataCell(Text(row.plan)),
                DataCell(Text('${row.days}')),
                DataCell(
                  GymStatusChip(
                    label: !row.verified
                        ? 'لم يتحقق'
                        : row.days == 0
                        ? 'منتهي'
                        : row.needsAction
                        ? 'إجراء مطلوب'
                        : 'متحقق',
                    tone: !row.verified || row.days == 0
                        ? GymTone.expired
                        : row.needsAction
                        ? GymTone.action
                        : GymTone.verified,
                  ),
                ),
              ],
              onSelectChanged: (_) => onRowTap(row),
            ),
        ],
      ),
    );
  }
}

/// شريط تصفية يعمل فوق الجدول، لا محلّه.
class AdminFilters extends StatelessWidget {
  final Set<AdminFilter> selected;
  final ValueChanged<Set<AdminFilter>> onChanged;

  const AdminFilters({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<AdminFilter>(
      segments: const [
        ButtonSegment(value: AdminFilter.all, label: Text('الكل')),
        ButtonSegment(
          value: AdminFilter.action,
          label: Text('يحتاج إجراء'),
          icon: Icon(Icons.bolt_outlined),
        ),
        ButtonSegment(
          value: AdminFilter.unverified,
          label: Text('لم يتحقق'),
          icon: Icon(Icons.pending_actions_outlined),
        ),
      ],
      selected: selected,
      onSelectionChanged: onChanged,
    );
  }
}

enum AdminFilter { all, action, unverified }
