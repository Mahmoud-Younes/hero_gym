import 'package:flutter/material.dart';

import 'package:hero_gym/core/theming/gym_tokens.dart';

void showServicePublishSheet({
  required BuildContext context,
  required Future<void> Function(String name, String description) onSave,
}) {
  final name = TextEditingController();
  final description = TextEditingController();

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
          Text('نشر خدمة', style: Theme.of(sheetContext).textTheme.titleLarge),
          const SizedBox(height: GymTokens.spaceLg),
          TextField(
            controller: name,
            decoration: const InputDecoration(labelText: 'اسم الخدمة'),
          ),
          const SizedBox(height: GymTokens.spaceMd),
          TextField(
            controller: description,
            decoration: const InputDecoration(labelText: 'الوصف'),
            maxLines: 2,
          ),
          const SizedBox(height: GymTokens.spaceLg),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () async {
                if (name.text.trim().isEmpty) return;
                try {
                  await onSave(name.text, description.text);
                } catch (_) {
                  // Boundary: keep the publish sheet open when the write fails.
                  if (!sheetContext.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تعذّر نشر الخدمة. حاول مرة أخرى.'),
                    ),
                  );
                  return;
                }
                if (!sheetContext.mounted) return;
                Navigator.of(sheetContext).pop();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('تم نشر الخدمة')));
              },
              child: const Text('نشر'),
            ),
          ),
        ],
      ),
    ),
  );
}
