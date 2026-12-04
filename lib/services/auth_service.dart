import '../config/api_config.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _api = ApiService();

  Future<void> sendOtp(String phoneE164) async {
    final response = await _api.post(ApiConfig.otpSend, data: {
      'phone_e164': phoneE164,
      'purpose': 'login',
    });
    if (response.statusCode != 200) throw Exception('Erreur envoi OTP');
  }

  Future<User> verifyOtp(String phoneE164, String code) async {
    final response = await _api.post(ApiConfig.otpVerify, data: {
      'phone_e164': phoneE164,
      'code': code,
      'purpose': 'login',
    });
    if (response.statusCode != 200) throw Exception(response.data['error'] ?? 'Code invalide');

    await _api.setToken(response.data['token']);
    return User.fromJson(response.data['user']);
  }

  Future<User> getMe() async {
    final response = await _api.get(ApiConfig.me);
    return User.fromJson(response.data);
  }

  Future<void> logout() async {
    try { await _api.post(ApiConfig.logout); } finally { await _api.clearToken(); }
  }
}
