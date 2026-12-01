import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';

void showReviewSheet({
  required BuildContext context,
  required ActionRequest action,
  required Future<void> Function(String status, String reason) onSave,
}) {
  final reason = TextEditingController();
  var status = 'تم التنفيذ';

  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => StatefulBuilder(
      builder: (sheetContext, setSheetState) => Padding(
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
              'مراجعة الإجراء',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: GymTokens.spaceSm),
            Text(
              'العضو ${action.memberId} · الحالة الحالية: ${action.status}',
              style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: GymTokens.spaceLg),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'تم التنفيذ', label: Text('تم التنفيذ')),
                ButtonSegment(value: 'مرفوض', label: Text('مرفوض')),
              ],
              selected: {status},
              onSelectionChanged: (value) =>
                  setSheetState(() => status = value.first),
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
                onPressed: () async {
                  final text = reason.text.trim();
                  if (text.isEmpty) return;
                  try {
                    await onSave(status, text);
                  } catch (_) {
                    // Boundary: keep the sheet open when Firebase rejects the review.
                    if (!sheetContext.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تعذّر حفظ المراجعة. حاول مرة أخرى.'),
                      ),
                    );
                    return;
                  }
                  if (!sheetContext.mounted) return;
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
    ),
  );
}
