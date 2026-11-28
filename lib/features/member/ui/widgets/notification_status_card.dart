import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hero_gym/features/member/logic/notification_cubit.dart';

class NotificationStatusCard extends StatelessWidget {
  const NotificationStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      builder: (context, state) {
        switch (state.status) {
          case NotificationStatus.loading:
            return const Card(
              child: ListTile(
                title: Text('جاري تجهيز الإشعارات...'),
                leading: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          case NotificationStatus.ready:
            return Card(
              child: ListTile(
                title: const Text('الإشعارات جاهزة'),
                subtitle: Text('معرّف التسجيل: ${state.registrationId ?? ''}'),
              ),
            );
          case NotificationStatus.error:
            return Card(
              child: ListTile(
                title: const Text('تعذّر تجهيز الإشعارات'),
                subtitle: Text(state.error ?? ''),
                trailing: IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: context.read<NotificationCubit>().init,
                ),
              ),
            );
          case NotificationStatus.initial:
            return const SizedBox.shrink();
        }
      },
    );
  }
}
