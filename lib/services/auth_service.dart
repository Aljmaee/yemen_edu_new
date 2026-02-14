 import 'api_service.dart';
import '../models/user_model.dart';
import '../config/constants.dart';

class AuthService {
  final ApiService _api = ApiService();

  Future<LoginResponse> login(String username, String password) async {
    try {
      final response = await _api.post(
        ApiEndpoints.login,
        data: {
          'username': username,
          'password': password,
        },
      );
      
      return LoginResponse.fromJson(response.data);
    } catch (e) {
      throw Exception('فشل تسجيل الدخول: $e');
    }
  }

  Future<void> logout() async {
    try {
      await _api.post(ApiEndpoints.logout);
    } catch (e) {
      // Ignore logout errors
    }
  }

  Future<User> getProfile() async {
    try {
      final response = await _api.get(ApiEndpoints.profile);
      return User.fromJson(response.data);
    } catch (e) {
      throw Exception('فشل تحميل الملف الشخصي: $e');
    }
  }
}
