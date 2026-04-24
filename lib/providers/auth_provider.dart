import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();

  bool isLoggedIn = false;
  bool isLoading = false;
  String? currentUser;
  String? error;

  AuthProvider() {
    initialize();
  }

  Future<void> initialize() async {
    if (_service.usersBox.isEmpty) {
      await _service.register('admin@gmail.com', '123456');
      await _service.register('user@gmail.com', '123456');
    }

    currentUser = _service.getCurrentUser();
    isLoggedIn = currentUser != null;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    final bool success = await _service.login(
      email.trim(),
      password.trim(),
    );

    isLoading = false;
    isLoggedIn = success;
    currentUser = _service.getCurrentUser();
    if (!success) {
      error = 'Email ou mot de passe incorrect';
    }
    notifyListeners();

    return success;
  }

  Future<void> logout() async {
    await _service.logout();
    isLoggedIn = false;
    currentUser = null;
    notifyListeners();
  }
}
