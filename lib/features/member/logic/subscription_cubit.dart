import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:hero_gym/core/service/subscription_cache.dart';
import 'package:hero_gym/features/member/domain/usecases/show_subscription.dart';

part 'subscription_cubit.freezed.dart';
part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  final ShowSubscription _showSubscription;
  final SubscriptionCache _cache;
  StreamSubscription<SubscriptionView>? _subscription;

  SubscriptionCubit(this._showSubscription, this._cache)
    : super(const SubscriptionState());

  void watch(String uid) {
    _subscription?.cancel();
    emit(const SubscriptionState(status: SubscriptionStatus.loading));
    _subscription = _showSubscription(uid).listen(
      (view) {
        emit(SubscriptionState(status: SubscriptionStatus.loaded, view: view));
        _cache.save(view).ignore();
      },
      onError: (Object error) => emit(
        SubscriptionState(
          status: SubscriptionStatus.error,
          error: error.toString(),
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
