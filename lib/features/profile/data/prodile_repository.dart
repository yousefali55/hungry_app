import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/dio_client.dart';
import 'package:hungry_app/features/profile/models/profile_model.dart';

class ProfileRepository {
  final Dio dio = DioClient().dio;
  Future<ProfileData> getProfile() async {
    try {
      final response = await dio.get('/profile');
      print(response);
      return ProfileData.fromJson(response.data['data']);
    } catch (e) {
      throw Exception('Failed to load profile: $e');
    }
  }
}
