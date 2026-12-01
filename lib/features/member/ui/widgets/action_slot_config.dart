import 'package:flutter/material.dart';

import 'package:hero_gym/features/member/domain/usecases/execute_action.dart';

/// فتحة الإجراء القابلة للتبديل.
///
/// قرار نوع الإجراء معلّق حتى ٢٠٢٧-٠١-١١ حسب قواعد `measurement/decision_rules.md`.
/// لتغيير الإجراء لاحقاً تُعدَّل هذه القيمة وحدها؛ لا تحتاج الشاشة إلى إعادة رسم.
class ActionSlotConfig {
  final MemberActionType type;
  final String label;
  final String hint;
  final IconData icon;

  const ActionSlotConfig({
    required this.type,
    required this.label,
    required this.hint,
    required this.icon,
  });
}

const ActionSlotConfig kActionSlot = ActionSlotConfig(
  type: MemberActionType.request,
  label: 'طلب خدمة',
  hint: 'يراجعه الإداري ويرد عليك',
  icon: Icons.request_quote_outlined,
);
