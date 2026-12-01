import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_action_slot.dart';
import 'package:hero_gym/core/widgets/gym_value_headline.dart';

void main() {
  testWidgets('GymValueHeadline shows the number as the heading', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GymTheme.dark,
        home: Scaffold(
          body: GymValueHeadline(
            days: 7,
            planLabel: 'شهري',
            asOf: DateTime(2026, 11, 28, 10, 30),
          ),
        ),
      ),
    );

    expect(find.text('7'), findsOneWidget);
    expect(find.text('يوم متبقية'), findsOneWidget);
    expect(find.textContaining('آخر تحديث'), findsOneWidget);
  });

  testWidgets('GymActionSlot confirms the single action', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: GymTheme.dark,
        home: Scaffold(
          body: GymActionSlot(
            label: 'طلب خدمة',
            hint: 'يراجعه الإداري ويرد عليك',
            icon: Icons.request_quote_outlined,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(tapped, isTrue);
  });
}
