import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Stream<String?> authStateChanges();
  String? currentUid();
  String? currentEmail();
  bool isEmailVerified();
  Future<String?> currentRole();
  Future<void> signIn({required String email, required String password});
  Future<void> signUp({required String email, required String password});
  Future<void> sendEmailVerification();
  Future<void> sendPasswordReset(String email);
  Future<bool> refreshEmailVerified();
  Future<void> signOut();
}

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _auth;

  FirebaseAuthRepository(this._auth);

  @override
  Stream<String?> authStateChanges() =>
      _auth.authStateChanges().map((user) => user?.uid);

  @override
  String? currentUid() => _auth.currentUser?.uid;

  @override
  String? currentEmail() => _auth.currentUser?.email;

  @override
  bool isEmailVerified() => _auth.currentUser?.emailVerified ?? false;

  @override
  Future<String?> currentRole() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    final result = await user.getIdTokenResult(true);
    return result.claims?['role'] as String?;
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
    final user = _auth.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    }
  }

  @override
  Future<void> signUp({required String email, required String password}) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await credential.user?.sendEmailVerification();
  }

  @override
  Future<void> sendEmailVerification() async {
    await _auth.currentUser?.sendEmailVerification();
  }

  @override
  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  @override
  Future<bool> refreshEmailVerified() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    await user.reload();
    return _auth.currentUser?.emailVerified ?? false;
  }

  @override
  Future<void> signOut() => _auth.signOut();
}
