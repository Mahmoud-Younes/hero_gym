import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/showcase/ui/showcase_screen.dart';

void main() {
  testWidgets('showcase moves from problem to solution to proof', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: GymTheme.dark, home: const ShowcaseScreen()),
    );

    expect(find.text('الورقة والكلام'), findsOneWidget);

    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();
    expect(find.text('مصدر واحد وإجراء واحد'), findsOneWidget);

    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();
    expect(find.text('القياس قبل البناء'), findsOneWidget);
    expect(find.text('ابدأ العرض'), findsOneWidget);
  });
}
