/// صف توضيحي (synthetic) للوحة الإدارة. لا يُستخدم كبيانات عضو حقيقية.
class AdminMember {
  final String name;
  final String plan;
  final int days;
  final bool verified;
  final bool needsAction;

  const AdminMember({
    required this.name,
    required this.plan,
    required this.days,
    required this.verified,
    this.needsAction = false,
  });
}

const List<AdminMember> adminSyntheticRows = [
  AdminMember(
    name: 'محمود علي',
    plan: 'شهري',
    days: 3,
    verified: true,
    needsAction: true,
  ),
  AdminMember(name: 'سارة حسن', plan: 'سنوي', days: 142, verified: true),
  AdminMember(name: 'أحمد إبراهيم', plan: 'شهري', days: 19, verified: false),
  AdminMember(name: 'منى عبد الله', plan: 'شهري', days: 0, verified: true),
  AdminMember(name: 'كريم فتحي', plan: 'سنوي', days: 88, verified: true),
];
