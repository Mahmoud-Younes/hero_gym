import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

enum AdminStatus { initial, loading, ready, error }

class AdminState {
  final AdminStatus status;
  final List<Member> members;
  final List<Subscription> subscriptions;
  final List<Service> services;
  final List<ActionRequest> actions;
  final String? error;

  const AdminState({
    this.status = AdminStatus.initial,
    this.members = const [],
    this.subscriptions = const [],
    this.services = const [],
    this.actions = const [],
    this.error,
  });

  AdminState copyWith({
    AdminStatus? status,
    List<Member>? members,
    List<Subscription>? subscriptions,
    List<Service>? services,
    List<ActionRequest>? actions,
    String? error,
  }) {
    return AdminState(
      status: status ?? this.status,
      members: members ?? this.members,
      subscriptions: subscriptions ?? this.subscriptions,
      services: services ?? this.services,
      actions: actions ?? this.actions,
      error: error,
    );
  }
}
