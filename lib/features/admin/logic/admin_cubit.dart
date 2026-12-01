import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/admin/logic/admin_state.dart';
import 'package:hero_gym/features/member/data/models/action_request.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

class AdminCubit extends Cubit<AdminState> {
  final MemberRepository _members;
  final AuthRepository _auth;
  StreamSubscription<List<Member>>? _memberSub;
  StreamSubscription<List<Subscription>>? _subscriptionSub;
  StreamSubscription<List<Service>>? _serviceSub;
  StreamSubscription<List<ActionRequest>>? _actionSub;

  AdminCubit(this._members, this._auth) : super(const AdminState());

  String get _actor => _auth.currentUid() ?? 'unknown';

  void start() {
    _memberSub?.cancel();
    _subscriptionSub?.cancel();
    _serviceSub?.cancel();
    _actionSub?.cancel();

    emit(state.copyWith(status: AdminStatus.loading));
    _memberSub = _members.watchAllMembers().listen(
      (value) =>
          emit(state.copyWith(status: AdminStatus.ready, members: value)),
      onError: _onError,
    );
    _subscriptionSub = _members.watchAllSubscriptions().listen(
      (value) =>
          emit(state.copyWith(status: AdminStatus.ready, subscriptions: value)),
      onError: _onError,
    );
    _serviceSub = _members.watchServices().listen(
      (value) =>
          emit(state.copyWith(status: AdminStatus.ready, services: value)),
      onError: _onError,
    );
    _actionSub = _members.watchActions().listen(
      (value) =>
          emit(state.copyWith(status: AdminStatus.ready, actions: value)),
      onError: _onError,
    );
  }

  void _onError(Object error) {
    emit(state.copyWith(status: AdminStatus.error, error: error.toString()));
  }

  Future<void> reviewAction({
    required ActionRequest action,
    required String status,
    required String reason,
  }) {
    return _members.reviewAction(
      actionId: action.id,
      status: status,
      actor: _actor,
      reason: reason,
    );
  }

  Future<void> updateSubscription({
    required Member member,
    required String planType,
    required DateTime endDate,
    required String reason,
  }) {
    return _members.updateSubscription(
      memberId: member.id,
      planType: planType,
      endDate: endDate,
      actor: _actor,
      reason: reason,
    );
  }

  Future<void> saveService({
    required String name,
    required String description,
  }) {
    return _members.saveService(
      Service(
        id: '',
        name: name.trim(),
        description: description.trim(),
        active: true,
      ),
    );
  }

  @override
  Future<void> close() {
    _memberSub?.cancel();
    _subscriptionSub?.cancel();
    _serviceSub?.cancel();
    _actionSub?.cancel();
    return super.close();
  }
}
