import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';

/// صندوق إشعارات العضو: قائمة مباشرة من `notifications_log`.
class NotificationsCubit extends Cubit<List<NotificationEvent>> {
  final NotificationRepository _repository;
  final AuthRepository _auth;
  StreamSubscription<List<NotificationEvent>>? _subscription;

  NotificationsCubit(this._repository, this._auth) : super(const []);

  void start() {
    _subscription?.cancel();
    final uid = _auth.currentUid() ?? '';
    _subscription = _repository.watchEvents(uid).listen(
      emit,
      onError: (_) => emit(const []),
    );
  }

  Future<void> open(NotificationEvent event) async {
    if (!event.isSeen) await _repository.markOpened(event.id);
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
