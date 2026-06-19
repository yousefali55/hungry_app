import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/features/auth/data/auth_repository.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository authRepository;

  RegisterCubit(this.authRepository) : super(RegisterInitial());

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? selectedImage;

  void selectImage(File image) {
    selectedImage = image;
    emit(RegisterImageSelected(image));
  }

  Future<void> register() async {
    if (selectedImage == null) {
      emit(RegisterFailure('Please choose a profile image'));
      return;
    }

    emit(RegisterLoading());

    try {
      await authRepository.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
        imagePath: selectedImage!.path,
      );

      emit(RegisterSuccess());
    } catch (e) {
      if (e is DioException) {
        emit(RegisterFailure(ApiError.extractErrorMessage(e)));
        return;
      }

      emit(RegisterFailure('Registration failed'));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
