import 'package:hero_gym/core/firebase/model_helpers.dart';

class Member {
  final String id;
  final String paperNumber;
  final String name;
  final String phone;
  final String email;
  final String authUid;
  final String verificationState;
  final String? subscriptionRef;
  final DateTime? createdAt;

  const Member({
    required this.id,
    required this.paperNumber,
    required this.name,
    required this.phone,
    required this.email,
    required this.authUid,
    required this.verificationState,
    this.subscriptionRef,
    this.createdAt,
  });

  bool get isVerified => verificationState == 'متحقق منه';

  factory Member.fromMap(String id, Map<String, dynamic> map) {
    return Member(
      id: id,
      paperNumber: (map['paperNumber'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      phone: (map['phone'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      authUid: (map['authUid'] as String?) ?? '',
      verificationState: (map['verificationState'] as String?) ?? 'مُدخل',
      subscriptionRef: map['subscriptionRef'] as String?,
      createdAt: dateFrom(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'paperNumber': paperNumber,
      'name': name,
      'phone': phone,
      'email': email,
      'authUid': authUid,
      'verificationState': verificationState,
      'subscriptionRef': subscriptionRef,
      'createdAt': dateTo(createdAt),
    };
  }
}
