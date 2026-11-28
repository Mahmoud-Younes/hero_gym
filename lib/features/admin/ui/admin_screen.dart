import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/firebase/auth_repo.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_legend_strip.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/admin/data/models/admin_member.dart';
import 'package:hero_gym/features/admin/ui/widgets/admin_table.dart';
import 'package:hero_gym/features/admin/ui/widgets/review_sheet.dart';

/// مفهوم وضع الإدارة داخل نفس التطبيق. الصفوف بيانات توضيحية.
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int _destination = 0;
  Set<AdminFilter> _filter = {AdminFilter.all};

  List<AdminMember> get _rows => switch (_filter.first) {
    AdminFilter.all => adminSyntheticRows,
    AdminFilter.action =>
      adminSyntheticRows.where((row) => row.needsAction).toList(),
    AdminFilter.unverified =>
      adminSyntheticRows.where((row) => !row.verified).toList(),
  };

  Widget _overview(BuildContext context) {
    final theme = Theme.of(context);
    final rows = _rows;

    return ListView(
      padding: const EdgeInsets.all(GymTokens.spaceLg),
      children: [
        Row(
          children: [
            Text('اللوحة الحية', style: theme.textTheme.headlineMedium),
            const SizedBox(width: GymTokens.spaceMd),
            const GymStatusChip(label: 'بيانات توضيحية'),
          ],
        ),
        const SizedBox(height: GymTokens.spaceLg),
        AdminFilters(
          selected: _filter,
          onChanged: (value) => setState(() => _filter = value),
        ),
        const SizedBox(height: GymTokens.spaceLg),
        if (rows.isEmpty)
          const GymStatusChip(label: 'لا توجد صفوف في هذا العرض')
        else
          AdminTable(
            rows: rows,
            onRowTap: (row) => showReviewSheet(context, row),
          ),
        const SizedBox(height: GymTokens.spaceXl),
        const GymLegendStrip(),
      ],
    );
  }

  Widget _content() {
    return switch (_destination) {
      0 => _overview(context),
      1 => ListView(
        padding: const EdgeInsets.all(GymTokens.spaceLg),
        children: [
          Text('الأعضاء', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: GymTokens.spaceMd),
          const GymStatusChip(label: 'قائمة كاملة قريباً'),
        ],
      ),
      _ => ListView(
        padding: const EdgeInsets.all(GymTokens.spaceLg),
        children: [
          Text('الخدمات', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: GymTokens.spaceMd),
          const GymStatusChip(label: 'نشر الخدمات قريباً'),
        ],
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة Hero Gym'),
        actions: [
          IconButton(
            tooltip: 'تسجيل الخروج',
            icon: const Icon(Icons.logout_outlined),
            onPressed: sl<AuthRepository>().signOut,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 720) {
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: _destination,
                  onDestinationSelected: (index) =>
                      setState(() => _destination = index),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard_outlined),
                      selectedIcon: Icon(Icons.dashboard),
                      label: Text('نظرة عامة'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.people_outline),
                      selectedIcon: Icon(Icons.people),
                      label: Text('الأعضاء'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.local_activity_outlined),
                      selectedIcon: Icon(Icons.local_activity),
                      label: Text('الخدمات'),
                    ),
                  ],
                ),
                const VerticalDivider(width: GymTokens.stroke),
                Expanded(child: _content()),
              ],
            );
          }
          return Column(
            children: [
              Expanded(child: _content()),
              NavigationBar(
                selectedIndex: _destination,
                onDestinationSelected: (index) =>
                    setState(() => _destination = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.dashboard_outlined),
                    label: 'نظرة عامة',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.people_outline),
                    label: 'الأعضاء',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.local_activity_outlined),
                    label: 'الخدمات',
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
