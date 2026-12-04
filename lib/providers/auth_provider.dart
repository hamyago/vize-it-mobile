import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  bool _loading = false;
  String? _error;

  User? get user => _user;
  bool get loading => _loading;
  String? get error => _error;
  bool get isLoggedIn => _user != null;

  Future<void> sendOtp(String phone) async {
    _loading = true; _error = null; notifyListeners();
    try {
      await _authService.sendOtp(phone);
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _loading = false; notifyListeners();
    }
  }

  Future<void> verifyOtp(String phone, String code) async {
    _loading = true; _error = null; notifyListeners();
    try {
      _user = await _authService.verifyOtp(phone, code);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _loading = false; notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _user = null;
    notifyListeners();
  }
}
