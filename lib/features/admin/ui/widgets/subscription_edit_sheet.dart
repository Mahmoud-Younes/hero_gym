import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

void showSubscriptionEditSheet({
  required BuildContext context,
  required Member member,
  required Subscription? subscription,
  required Future<void> Function(String plan, DateTime endDate, String reason)
  onSave,
}) {
  final plan = TextEditingController(text: subscription?.planType ?? 'شهري');
  final endDate = TextEditingController(
    text: subscription?.endDate?.toIso8601String().substring(0, 10) ?? '',
  );
  final reason = TextEditingController();

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        left: GymTokens.spaceLg,
        right: GymTokens.spaceLg,
        top: GymTokens.spaceLg,
        bottom:
            MediaQuery.of(sheetContext).viewInsets.bottom + GymTokens.spaceLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'تعديل اشتراك ${member.name}',
            style: Theme.of(sheetContext).textTheme.titleLarge,
          ),
          const SizedBox(height: GymTokens.spaceLg),
          TextField(
            controller: plan,
            decoration: const InputDecoration(labelText: 'نوع الاشتراك'),
          ),
          const SizedBox(height: GymTokens.spaceMd),
          TextField(
            controller: endDate,
            decoration: const InputDecoration(
              labelText: 'تاريخ الانتهاء',
              hintText: 'yyyy-mm-dd',
            ),
            keyboardType: TextInputType.datetime,
          ),
          const SizedBox(height: GymTokens.spaceMd),
          TextField(
            controller: reason,
            decoration: const InputDecoration(labelText: 'سبب التعديل'),
            maxLines: 2,
          ),
          const SizedBox(height: GymTokens.spaceLg),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () async {
                final parsed = DateTime.tryParse(endDate.text.trim());
                final why = reason.text.trim();
                if (parsed == null || why.isEmpty) return;
                try {
                  await onSave(plan.text.trim(), parsed, why);
                } catch (_) {
                  // Boundary: keep the edit sheet open when the write fails.
                  if (!sheetContext.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تعذّر حفظ التعديل. حاول مرة أخرى.'),
                    ),
                  );
                  return;
                }
                if (!sheetContext.mounted) return;
                Navigator.of(sheetContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم حفظ التعديل في سجل التغييرات'),
                  ),
                );
              },
              child: const Text('حفظ التعديل'),
            ),
          ),
        ],
      ),
    ),
  );
}
