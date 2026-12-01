import 'package:flutter/material.dart';

import 'package:hero_gym/core/di/dependency_injection.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/core/widgets/gym_status_chip.dart';

/// بوابة التحقق: لا يستخدم العضو التطبيق قبل تأكيد إيميله.
class VerifyEmailScreen extends StatelessWidget {
  final VoidCallback onVerified;

  const VerifyEmailScreen({super.key, required this.onVerified});

  Future<void> _resend(BuildContext context) async {
    try {
      await sl<AuthRepository>().sendEmailVerification();
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('أُعيد إرسال رسالة التحقق')));
    } catch (_) {
      // Boundary: keep the user here and tell them to retry.
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذّر إرسال الرسالة. حاول مرة أخرى.')),
      );
    }
  }

  Future<void> _continue(BuildContext context) async {
    final verified = await sl<AuthRepository>().refreshEmailVerified();
    if (verified) {
      onVerified();
      return;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('لم يكتمل التحقق بعد. افتح بريدك ثم حاول مرة أخرى.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final email = sl<AuthRepository>().currentEmail() ?? 'بريدك الإلكتروني';
    return Scaffold(
      appBar: AppBar(
        title: const Text('تأكيد الإيميل'),
        actions: [
          IconButton(
            tooltip: 'تسجيل الخروج',
            icon: const Icon(Icons.logout_outlined),
            onPressed: sl<AuthRepository>().signOut,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(GymTokens.spaceLg),
          children: [
            const GymStatusChip(
              label: 'بانتظار التحقق',
              tone: GymTone.action,
              icon: Icons.mark_email_unread_outlined,
            ),
            const SizedBox(height: GymTokens.spaceLg),
            Text('تحقق من بريدك', style: theme.textTheme.headlineMedium),
            const SizedBox(height: GymTokens.spaceMd),
            Text(
              'أرسلنا رابط تحقق إلى $email. افتح الرابط ثم عد إلى هنا.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: GymTokens.spaceXl),
            FilledButton(
              onPressed: () => _continue(context),
              child: const Text('تحققت، متابعة'),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => _resend(context),
                child: const Text('إعادة إرسال رسالة التحقق'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
