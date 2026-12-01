import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/app/demo_config.dart';
import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/domain/usecases/execute_action.dart';
import 'package:hero_gym/features/member/domain/usecases/log_value_event.dart';
import 'package:hero_gym/features/member/logic/notification_cubit.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';
import 'package:hero_gym/features/member/ui/widgets/action_slot_config.dart';
import 'package:hero_gym/features/member/ui/widgets/member_bloc_listener.dart';
import 'package:hero_gym/features/member/ui/widgets/services_page.dart';
import 'package:hero_gym/features/member/ui/widgets/subscription_overview.dart';
import 'package:hero_gym/features/notifications/ui/widgets/notification_bell.dart';

class MemberScreen extends StatelessWidget {
  final String uid;

  const MemberScreen({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<SubscriptionCubit>()..watch(uid)),
        BlocProvider(create: (_) => sl<NotificationCubit>()..init()),
      ],
      child: MemberView(uid: uid),
    );
  }
}

class MemberView extends StatefulWidget {
  final String uid;

  const MemberView({super.key, required this.uid});

  @override
  State<MemberView> createState() => _MemberViewState();
}

class _MemberViewState extends State<MemberView> {
  int _destination = 0;
  bool _submitting = false;
  bool _done = false;

  Future<void> _confirmAndRun(BuildContext context, String memberId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(kActionSlot.label),
        content: const Text(
          'سيُرسل طلبك إلى الإدارة. يمكنك متابعة الحالة من هذه الشاشة.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    setState(() => _submitting = true);
    try {
      await sl<ExecuteAction>()(
        memberId: memberId,
        type: kActionSlot.type,
        note: 'من شاشة العضو',
      );
      await sl<LogValueEvent>()(
        memberId: memberId,
        event: 'action_submitted',
        detail: kActionSlot.type.name,
      );
      if (!context.mounted) return;
      setState(() => _done = true);
      _message(context, 'تم إرسال الطلب');
    } catch (_) {
      // Boundary: Firebase can raise several non-recoverable exceptions here.
      // One plain-language message is shown instead of leaking technical detail.
      // Revisit when the repository exposes typed failures for each action.
      if (!context.mounted) return;
      _message(context, 'تعذّر إرسال الطلب. حاول مرة أخرى.');
    } finally {
      if (context.mounted) setState(() => _submitting = false);
    }
  }

  void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _retry(BuildContext context) {
    final uid = sl<AuthRepository>().currentUid();
    if (uid != null) context.read<SubscriptionCubit>().watch(uid);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_destination == 0 ? 'اشتراكي' : 'الخدمات'),
        actions: [
          NotificationBell(uid: widget.uid),
          if (!DemoConfig.enabled)
            IconButton(
              tooltip: 'تسجيل الخروج',
              icon: const Icon(Icons.logout_outlined),
              onPressed: sl<AuthRepository>().signOut,
            ),
        ],
      ),
      body: Stack(
        children: [
          _destination == 0
              ? SubscriptionOverview(
                  onSubmit: _confirmAndRun,
                  onRetry: _retry,
                  submitting: _submitting,
                  done: _done,
                )
              : const ServicesPage(),
          const MemberBlocListener(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _destination,
        onDestinationSelected: (index) => setState(() => _destination = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined),
            selectedIcon: Icon(Icons.credit_card),
            label: 'اشتراكي',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_activity_outlined),
            selectedIcon: Icon(Icons.local_activity),
            label: 'الخدمات',
          ),
        ],
      ),
    );
  }
}
