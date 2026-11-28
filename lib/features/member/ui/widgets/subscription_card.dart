import 'package:flutter/material.dart';

import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

class SubscriptionCard extends StatelessWidget {
  final Member? member;
  final Subscription? subscription;

  const SubscriptionCard({
    super.key,
    required this.member,
    required this.subscription,
  });

  @override
  Widget build(BuildContext context) {
    final sub = subscription;
    if (sub == null) {
      return const Card(
        child: ListTile(
          title: Text('لا يوجد اشتراك مرتبط بهذا الحساب'),
          subtitle: Text('راجع الإدارة لتأكيد بياناتك'),
        ),
      );
    }

    final asOf = sub.asOf;
    final stale =
        asOf != null &&
        DateTime.now().difference(asOf) > const Duration(hours: 24);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اشتراك ${sub.planType}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text('الأيام المتبقية: ${sub.daysRemaining}'),
            if (sub.endDate != null)
              Text(
                'تاريخ الانتهاء: ${sub.endDate!.toIso8601String().substring(0, 10)}',
              ),
            const SizedBox(height: 8),
            Text('حالة التحقق: ${member?.verificationState ?? 'غير معروف'}'),
            if (stale)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'البيانات غير محدّثة، راجع الإدارة',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
