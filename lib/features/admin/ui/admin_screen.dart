import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/app/demo_config.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_legend_strip.dart';
import 'package:hero_gym/core/widgets/gym_state_view.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';
import 'package:hero_gym/features/admin/logic/admin_cubit.dart';
import 'package:hero_gym/features/admin/logic/admin_state.dart';
import 'package:hero_gym/features/admin/ui/widgets/action_queue.dart';
import 'package:hero_gym/features/admin/ui/widgets/admin_filters.dart';
import 'package:hero_gym/features/admin/ui/widgets/admin_table.dart';
import 'package:hero_gym/features/admin/ui/widgets/review_sheet.dart';
import 'package:hero_gym/features/admin/ui/widgets/service_publish_sheet.dart';
import 'package:hero_gym/features/admin/ui/widgets/subscription_edit_sheet.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AdminCubit>()..start(),
      child: const AdminView(),
    );
  }
}

class AdminView extends StatefulWidget {
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView> {
  int _destination = 0;
  Set<AdminFilter> _filter = {AdminFilter.all};

  List<ActionRequest> _filteredActions(List<ActionRequest> actions) {
    return switch (_filter.first) {
      AdminFilter.all => actions,
      AdminFilter.pending =>
        actions.where((action) => action.status == 'جديد').toList(),
      AdminFilter.done =>
        actions.where((action) => action.status != 'جديد').toList(),
    };
  }

  void _review(BuildContext context, ActionRequest action) {
    final cubit = context.read<AdminCubit>();
    showReviewSheet(
      context: context,
      action: action,
      onSave: (status, reason) =>
          cubit.reviewAction(action: action, status: status, reason: reason),
    );
  }

  void _editSubscription(BuildContext context, Member member) {
    final cubit = context.read<AdminCubit>();
    final state = cubit.state;
    Subscription? subscription;
    for (final candidate in state.subscriptions) {
      if (candidate.memberId == member.id) {
        subscription = candidate;
        break;
      }
    }
    showSubscriptionEditSheet(
      context: context,
      member: member,
      subscription: subscription,
      onSave: (plan, endDate, reason) => cubit.updateSubscription(
        member: member,
        planType: plan,
        endDate: endDate,
        reason: reason,
      ),
    );
  }

  void _publishService(BuildContext context) {
    final cubit = context.read<AdminCubit>();
    showServicePublishSheet(
      context: context,
      onSave: (name, description) =>
          cubit.saveService(name: name, description: description),
    );
  }

  Widget _overview(AdminState state) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(GymTokens.spaceLg),
      children: [
        Row(
          children: [
            Text('اللوحة الحية', style: theme.textTheme.headlineMedium),
            const SizedBox(width: GymTokens.spaceMd),
            const GymStatusChip(label: 'بيانات مباشرة', tone: GymTone.verified),
          ],
        ),
        const SizedBox(height: GymTokens.spaceLg),
        AdminFilters(
          selected: _filter,
          onChanged: (value) => setState(() => _filter = value),
        ),
        const SizedBox(height: GymTokens.spaceLg),
        ActionQueue(
          actions: _filteredActions(state.actions),
          onReview: (action) => _review(context, action),
        ),
        const Divider(),
        AdminTable(
          members: state.members,
          subscriptions: state.subscriptions,
          onMemberTap: (member) => _editSubscription(context, member),
        ),
        const SizedBox(height: GymTokens.spaceXl),
        const GymLegendStrip(),
      ],
    );
  }

  Widget _members(AdminState state) {
    return ListView(
      padding: const EdgeInsets.all(GymTokens.spaceLg),
      children: [
        Text('الأعضاء', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: GymTokens.spaceLg),
        AdminTable(
          members: state.members,
          subscriptions: state.subscriptions,
          onMemberTap: (member) => _editSubscription(context, member),
        ),
      ],
    );
  }

  Widget _services(AdminState state) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(GymTokens.spaceLg),
      children: [
        Row(
          children: [
            Text('الخدمات', style: theme.textTheme.headlineMedium),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => _publishService(context),
              icon: const Icon(Icons.add),
              label: const Text('خدمة جديدة'),
            ),
          ],
        ),
        const SizedBox(height: GymTokens.spaceLg),
        if (state.services.isEmpty)
          GymStateView.empty(
            message: 'لا توجد خدمات منشورة بعد',
            detail: 'أضف أول خدمة ليتمكن الأعضاء من رؤيتها.',
          )
        else
          for (final service in state.services)
            ListTile(
              title: Text(service.name),
              subtitle: Text(service.description),
            ),
      ],
    );
  }

  Widget _content(AdminState state) {
    return switch (_destination) {
      0 => _overview(state),
      1 => _members(state),
      _ => _services(state),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة Hero Gym'),
        actions: [
          if (!DemoConfig.enabled)
            IconButton(
              tooltip: 'تسجيل الخروج',
              icon: const Icon(Icons.logout_outlined),
              onPressed: sl<AuthRepository>().signOut,
            ),
        ],
      ),
      body: BlocBuilder<AdminCubit, AdminState>(
        builder: (context, state) {
          if (state.status == AdminStatus.loading ||
              state.status == AdminStatus.initial) {
            return GymStateView.loading(message: 'جاري تحميل لوحة الإدارة...');
          }
          if (state.status == AdminStatus.error) {
            return GymStateView.error(
              message: 'تعذّر تحميل لوحة الإدارة',
              onRetry: context.read<AdminCubit>().start,
            );
          }
          return LayoutBuilder(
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
                    Expanded(child: _content(state)),
                  ],
                );
              }
              return Column(
                children: [
                  Expanded(child: _content(state)),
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
          );
        },
      ),
    );
  }
}
