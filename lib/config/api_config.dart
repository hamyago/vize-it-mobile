class ApiConfig {
  static const String baseUrl = 'https://api.vize-it.com/api/v1';
  static const String wsUrl = 'wss://ws.vize-it.com';

  static const String otpSend = '/auth/otp/send';
  static const String otpVerify = '/auth/otp/verify';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';
  static const String visits = '/visits';
  static const String scans = '/scans';

  static const String tokenKey = 'vize_it_token';
  static const String userKey = 'vize_it_user';
}
