import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/core/utils/perfs_helper.dart';
import 'package:hungry_app/features/auth/data/auth_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepository authRepository;

  LoginCubit(this.authRepository) : super(LoginInitial());

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> login() async {
    emit(LoginLoading());

    try {
      final token = await authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await PerfsHelper.setToken(token);

      emit(LoginSuccess());
    } catch (e) {
      if (e is DioException) {
        emit(LoginFailure(ApiError.extractErrorMessage(e)));
        return;
      }

      emit(LoginFailure("Unknown error"));
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
