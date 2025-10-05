import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';
import '../services/auth_service.dart';

final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier();
});

/// Controls authentication state and session persistence.
class AuthNotifier extends StateNotifier<User?> {
  final AuthService _authService = AuthService();

  AuthNotifier() : super(null) {
    checkSession();
  }

  /// Logs in and persists the user session.
  Future<void> login(String email, String password) async {
    try {
      state = await _authService.login(email, password);
      if (state != null) {
        await _saveUser(state!);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  /// Registers and persists the user session.
  Future<void> register(String name, String email, String password) async {
    try {
      state = await _authService.register(name, email, password);
      if (state != null) {
        await _saveUser(state!);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  /// Loads any previously saved user session into state.
  Future<void> checkSession() async {
    state = await _loadUser();
  }

  /// Clears persisted user session and resets state.
  Future<void> logout() async {
    await _clearUser();
    state = null;
  }

  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', user.toJsonString());
  }

  Future<User?> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  Future<void> _clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
  }
}
