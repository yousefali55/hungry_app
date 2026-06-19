import 'package:shared_preferences/shared_preferences.dart';

class PerfsHelper {
  static const String _tokenKey = 'auth_token';
  static Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    print('----------------------Token saved: $token'); // Debug print to verify token saving
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    print('----------------------Token retrieved: ${prefs.getString(_tokenKey)}'); // Debug print to verify token retrieval
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    print('----------------------Token cleared'); // Debug print to verify token clearing
  }
}
