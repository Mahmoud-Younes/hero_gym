part of 'sign_up_cubit.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default(SignUpStatus.initial) SignUpStatus status,
    @Default('') String email,
    @Default('') String password,
    @Default('') String confirmPassword,
    String? error,
  }) = _SignUpState;
}
