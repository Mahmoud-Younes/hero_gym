import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/member/domain/usecases/claim_member.dart';

/// يربط الحساب الموثّق بالسجل الورقي عبر رقم العضو.
class ClaimMemberScreen extends StatefulWidget {
  const ClaimMemberScreen({super.key});

  @override
  State<ClaimMemberScreen> createState() => _ClaimMemberScreenState();
}

class _ClaimMemberScreenState extends State<ClaimMemberScreen> {
  final _paperNumber = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _paperNumber.dispose();
    super.dispose();
  }

  Future<void> _claim(BuildContext context) async {
    final number = _paperNumber.text.trim();
    if (number.isEmpty) return;
    setState(() => _saving = true);
    try {
      await sl<ClaimMember>()(number);
      if (!context.mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم ربط حسابك بسجلك الورقي')),
      );
    } catch (_) {
      // Boundary: missing or mismatched paper numbers stay on this screen.
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تعذّر الربط. تحقق من رقم العضو أو راجع الإدارة.'),
        ),
      );
    } finally {
      if (context.mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('ربط الحساب بالسجل')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(GymTokens.spaceLg),
          children: [
            Text(
              'أدخل رقم العضو الورقي',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: GymTokens.spaceMd),
            Text(
              'يوجد الرقم على كارتر العضوية أو في دفتر الاستقبال. سيراجع الإداري الربط.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: GymTokens.spaceXl),
            TextField(
              controller: _paperNumber,
              decoration: const InputDecoration(labelText: 'رقم العضو'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: GymTokens.spaceLg),
            FilledButton(
              onPressed: _saving ? null : () => _claim(context),
              child: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('ربط الحساب'),
            ),
          ],
        ),
      ),
    );
  }
}
