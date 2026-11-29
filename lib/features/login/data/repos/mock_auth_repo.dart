import 'dart:async';

import 'package:hero_gym/features/login/data/repos/auth_repo.dart';

/// هوية وهمية للتشغيل بدون مشروع Firebase حقيقي.
///
/// تسمح بتبديل الدور بين العضو والإدارة أثناء العرض التجريبي،
/// وتحافظ على نفس عقد [AuthRepository] الذي تستخدمه الشاشات.
class MockAuthRepository implements AuthRepository {
  final StreamController<String?> _authController =
      StreamController<String?>.broadcast();

  String _role;
  String? _uid;

  MockAuthRepository({String role = 'member'})
    : _role = role,
      _uid = role == 'admin' ? 'demo-admin' : 'demo-member';

  String get role => _role;

  bool get isSignedIn => _uid != null;

  @override
  Stream<String?> authStateChanges() => _authController.stream;

  @override
  String? currentUid() => _uid;

  @override
  String? currentEmail() => _role == 'admin'
      ? 'admin@herogym.demo'
      : 'member@herogym.demo';

  @override
  bool isEmailVerified() => true;

  @override
  Future<String?> currentRole() async => _role;

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    _role = email.toLowerCase().contains('admin') ? 'admin' : 'member';
    _uid = _role == 'admin' ? 'demo-admin' : 'demo-member';
    _authController.add(_uid);
  }

  @override
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    await signIn(email: email, password: password);
  }

  @override
  Future<void> sendEmailVerification() async {}

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<bool> refreshEmailVerified() async => true;

  @override
  Future<void> signOut() async {
    _uid = null;
    _authController.add(null);
  }

  /// يبدّل الدور ويُبقي المستخدم مسجّلاً لعرض جانبين من التطبيق.
  void switchRole(String role) {
    _role = role;
    _uid = role == 'admin' ? 'demo-admin' : 'demo-member';
    _authController.add(_uid);
  }

  void dispose() => _authController.close();
}
