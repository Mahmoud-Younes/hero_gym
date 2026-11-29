import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hero_gym/features/login/data/repos/auth_repo.dart';

part 'sign_up_cubit.freezed.dart';
part 'sign_up_state.dart';

enum SignUpStatus { initial, loading, success, error }

class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepository _auth;

  SignUpCubit(this._auth) : super(const SignUpState());

  void emailChanged(String value) =>
      emit(state.copyWith(email: value, error: null));

  void passwordChanged(String value) =>
      emit(state.copyWith(password: value, error: null));

  void confirmChanged(String value) =>
      emit(state.copyWith(confirmPassword: value, error: null));

  Future<void> signUp() async {
    final email = state.email.trim();
    final password = state.password;
    if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(email)) {
      emit(state.copyWith(error: 'أدخل إيميل صحيح'));
      return;
    }
    if (password.length < 6) {
      emit(state.copyWith(error: 'الباسورد لازم ٦ حروف على الأقل'));
      return;
    }
    if (password != state.confirmPassword) {
      emit(state.copyWith(error: 'الباسورد والتأكيد مش متطابقين'));
      return;
    }
    emit(
      SignUpState(
        status: SignUpStatus.loading,
        email: email,
        password: password,
        confirmPassword: state.confirmPassword,
      ),
    );
    try {
      await _auth.signUp(email: email, password: password);
      emit(const SignUpState(status: SignUpStatus.success));
    } catch (error) {
      emit(SignUpState(status: SignUpStatus.error, error: error.toString()));
    }
  }
}
