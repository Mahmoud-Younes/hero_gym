import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:hero_gym/features/member/domain/usecases/show_subscription.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

/// آخر قيمة معروفة للعرض عند انقطاع الاتصال.
/// تُحفظ كنسخة للقراءة فقط؛ لا تُستخدم مصدراً للتعديل أو للحساب.
class SubscriptionCache {
  static const _key = 'last_subscription_view';

  final SharedPreferences _prefs;

  const SubscriptionCache(this._prefs);

  Future<void> save(SubscriptionView view) async {
    final member = view.member;
    if (member == null) return;

    final subscription = view.subscription;
    final data = <String, Object?>{
      'member': {
        'id': member.id,
        'paperNumber': member.paperNumber,
        'name': member.name,
        'phone': member.phone,
        'email': member.email,
        'authUid': member.authUid,
        'verificationState': member.verificationState,
        'subscriptionRef': member.subscriptionRef,
        'createdAt': member.createdAt?.toIso8601String(),
      },
      'subscription': subscription == null
          ? null
          : {
              'id': subscription.id,
              'memberId': subscription.memberId,
              'planType': subscription.planType,
              'startDate': subscription.startDate?.toIso8601String(),
              'endDate': subscription.endDate?.toIso8601String(),
              'daysRemaining': subscription.daysRemaining,
              'asOf': subscription.asOf?.toIso8601String(),
            },
      'services': view.services
          .map(
            (service) => {
              'id': service.id,
              'name': service.name,
              'description': service.description,
              'active': service.active,
            },
          )
          .toList(),
    };
    await _prefs.setString(_key, jsonEncode(data));
  }

  Future<SubscriptionView?> read() async {
    final raw = _prefs.getString(_key);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final member = map['member'] as Map<String, dynamic>;
      final subscription = map['subscription'] as Map<String, dynamic>?;
      final services = (map['services'] as List<dynamic>? ?? [])
          .map(
            (item) => Service.fromMap(
              item['id'] as String,
              item as Map<String, dynamic>,
            ),
          )
          .toList();
      return SubscriptionView(
        member: Member.fromMap(member['id'] as String, member),
        subscription: subscription == null
            ? null
            : Subscription.fromMap(subscription['id'] as String, subscription),
        services: services,
      );
    } catch (_) {
      return null;
    }
  }
}
