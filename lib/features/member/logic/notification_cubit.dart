import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';
import 'package:hero_gym/core/service/notification_service.dart';
import 'package:hero_gym/features/member/data/models/notification_event.dart';

part 'notification_cubit.freezed.dart';
part 'notification_state.dart';

enum NotificationStatus { initial, loading, ready, error }

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository _repository;
  final LocalNotificationService _local;

  NotificationCubit(this._repository, this._local)
    : super(const NotificationState());

  Future<void> scheduleReminder(DateTime? endDate) async {
    if (endDate == null) return;
    try {
      await _local.scheduleExpiryReminder(endDate);
    } catch (_) {
      // The reminder is local; a failure here must not block the screen.
    }
  }

  Future<void> init() async {
    emit(const NotificationState(status: NotificationStatus.loading));
    await _local.init();
    try {
      await _repository.requestPermission();
      final idFuture = _repository.registrationIds().first;
      await _repository.register();
      final id = await idFuture.timeout(
        const Duration(seconds: 5),
        onTimeout: () => '',
      );
      await _repository.logEvent(
        NotificationEvent(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          trigger: 'registration',
          allocationNumber: '',
          tokenState: id.isEmpty ? 'missing' : 'registered',
          sendResult: 'none',
          delivery: 'none',
          createdAt: DateTime.now(),
        ),
      );
      emit(
        NotificationState(
          status: NotificationStatus.ready,
          registrationId: id.isEmpty ? 'لا يوجد معرّف تسجيل' : id,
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
