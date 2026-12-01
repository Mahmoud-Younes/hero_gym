import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:hero_gym/core/service/notification_service.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';

part 'notification_cubit.freezed.dart';
part 'notification_state.dart';

enum NotificationStatus { initial, loading, ready, error }

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository _repository;
  final LocalNotificationService _local;
  final AuthRepository _auth;

  NotificationCubit(this._repository, this._local, this._auth)
    : super(const NotificationState());

  Future<void> scheduleReminder(DateTime? endDate) async {
    if (endDate == null) return;
    try {
      await _local.scheduleExpiryReminder(endDate);
    } catch (_) {
      // التذكير محلي؛ فشله لا يوقف الشاشة.
    }
  }

  Future<void> init() async {
    emit(const NotificationState(status: NotificationStatus.loading));
    await _local.init();
    try {
      await _repository.requestPermission();
      await _repository.register();

      final token = await _repository.currentToken();
      final uid = _auth.currentUid() ?? '';
      if (token != null && token.isNotEmpty) {
        await _repository.saveToken(uid: uid, token: token);
      }

      await _repository.logEvent(
        NotificationEvent(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          trigger: 'registration',
          allocationNumber: '',
          tokenState: token == null || token.isEmpty ? 'missing' : 'registered',
          sendResult: 'none',
          delivery: 'none',
          authUid: uid,
        ),
      );
      emit(
        NotificationState(
          status: NotificationStatus.ready,
          registrationId: token,
        ),
      );
    } catch (error) {
      emit(
        NotificationState(
          status: NotificationStatus.error,
          error: error.toString(),
        ),
      );
    }
  }
}
