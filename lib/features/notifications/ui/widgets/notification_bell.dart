import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';

/// جرس الإشعارات بعدد غير المقروء، يفتح صندوق الإشعارات.
class NotificationBell extends StatelessWidget {
  final String uid;

  const NotificationBell({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<NotificationEvent>>(
      stream: sl<NotificationRepository>().watchEvents(uid),
      builder: (context, snapshot) {
        final unread = snapshot.data?.where((e) => !e.isSeen).length ?? 0;
        return Badge(
          isLabelVisible: unread > 0,
          label: Text('$unread'),
          child: IconButton(
            tooltip: 'الإشعارات',
            icon: const Icon(Icons.notifications_none),
            onPressed: () => Navigator.of(context).pushNamed(
              Routes.notifications,
            ),
          ),
        );
      },
    );
  }
}
