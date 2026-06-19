import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/dio_client.dart';

class AuthRepository {
  final Dio dio = DioClient().dio;

  Future<String> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        '/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      return response.data['data']['token'];
    } on DioException {
      rethrow;
    }
  }

  Future<String> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'image': await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split(Platform.pathSeparator).last,
        ),
      });

      final response = await dio.post(
        '/register',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        final responseData = data['data'];
        if (responseData is Map<String, dynamic> &&
            responseData['token'] != null) {
          return responseData['token'];
        }
        if (data['token'] != null) {
          return data['token'];
        }
      }

      return '';
    } on DioException {
      rethrow;
    }
  }
}
