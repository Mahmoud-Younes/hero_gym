import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:hero_gym/core/firebase/auth_repo.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

enum LoginStatus { initial, loading, success, error }

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _auth;

  LoginCubit(this._auth) : super(const LoginState());

  void emailChanged(String value) =>
      emit(state.copyWith(email: value, error: null));

  void passwordChanged(String value) =>
      emit(state.copyWith(password: value, error: null));

  Future<void> signIn() async {
    if (state.email.trim().isEmpty || state.password.isEmpty) {
      emit(state.copyWith(error: 'أدخل الإيميل والباسورد'));
      return;
    }
    final email = state.email.trim();
    final password = state.password;
    emit(LoginState(
      status: LoginStatus.loading,
      email: email,
      password: password,
    ));
    try {
      await _auth.signIn(email: email, password: password);
      emit(const LoginState(status: LoginStatus.success));
    } catch (error) {
      emit(LoginState(status: LoginStatus.error, error: error.toString()));
    }
  }
}
