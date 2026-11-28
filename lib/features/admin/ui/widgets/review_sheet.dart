import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/admin/data/models/admin_member.dart';

void showReviewSheet(BuildContext context, AdminMember row) {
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
            'مراجعة ${row.name}',
            style: Theme.of(sheetContext).textTheme.titleLarge,
          ),
          const SizedBox(height: GymTokens.spaceSm),
          Text(
            'اشتراك ${row.plan} · ${row.days} يوم متبقية',
            style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
              color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: GymTokens.spaceLg),
          TextField(
            controller: reason,
            decoration: const InputDecoration(
              labelText: 'سبب المراجعة',
              hintText: 'اكتب سبباً مختصراً',
            ),
            maxLines: 2,
          ),
          const SizedBox(height: GymTokens.spaceLg),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                if (reason.text.trim().isEmpty) return;
                Navigator.of(sheetContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تسجيل المراجعة')),
                );
              },
              child: const Text('ختم المراجعة'),
            ),
          ),
        ],
      ),
    ),
  );
}
