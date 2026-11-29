import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/data/repos/member_repo.dart';

class ClaimMember {
  final AuthRepository _auth;
  final MemberRepository _members;

  const ClaimMember(this._auth, this._members);

  Future<void> call(String paperNumber) async {
    final uid = _auth.currentUid();
    if (uid == null) {
      throw StateError('Sign in before claiming a member record');
    }
    if (!_auth.isEmailVerified()) {
      await _auth.sendEmailVerification();
      throw StateError('Verify your email before claiming a member record');
    }
    final email = _auth.currentEmail();
    if (email == null || email.isEmpty) {
      throw StateError('No email on the signed-in account');
    }
    await _members.claimMember(
      uid: uid,
      paperNumber: paperNumber.trim(),
      email: email,
    );
  }
}
