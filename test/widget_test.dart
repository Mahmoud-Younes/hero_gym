import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';
import 'package:hero_gym/features/member/ui/widgets/subscription_card.dart';

void main() {
  testWidgets('SubscriptionCard shows plan and remaining days', (tester) async {
    final member = Member(
      id: 'm1',
      paperNumber: 'T001',
      name: 'TEST_1',
      phone: '01000000001',
      email: 'test@example.com',
      authUid: 'u1',
      verificationState: 'متحقق منه',
      createdAt: DateTime(2026),
    );
    final subscription = Subscription(
      id: 's1',
      memberId: 'm1',
      planType: 'شهري',
      endDate: DateTime(2026, 12, 5),
      daysRemaining: 7,
      asOf: DateTime.now(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SubscriptionCard(member: member, subscription: subscription),
        ),
      ),
    );

    expect(find.textContaining('اشتراك شهري'), findsOneWidget);
    expect(find.textContaining('7'), findsWidgets);
  });
}
