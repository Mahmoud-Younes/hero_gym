part of 'subscription_cubit.dart';

enum SubscriptionStatus { initial, loading, loaded, error }

@freezed
abstract class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState({
    @Default(SubscriptionStatus.initial) SubscriptionStatus status,
    SubscriptionView? view,
    String? error,
  }) = _SubscriptionState;
}
