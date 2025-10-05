import 'dart:async';
import '../models/user.dart';

/// Simulates user authentication against a backend.
class AuthService {
  /// Mocks login by delaying and returning a [User] with a token.
  Future<User?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty) {
      throw Exception('Email is required');
    }
    if (password.isEmpty) {
      throw Exception('Password is required');
    }
    if (!email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters long');
    }

    // Simulate invalid credentials for specific test cases
    if (email == 'invalid@test.com' || password == 'wrongpassword') {
      throw Exception(
        'Invalid credentials. Please check your email and password.',
      );
    }

    return User(
      name: 'Mock User',
      email: email,
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  /// Mocks registration by delaying and returning a [User] with a token.
  Future<User?> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty) {
      throw Exception('Name is required');
    }
    if (email.isEmpty) {
      throw Exception('Email is required');
    }
    if (password.isEmpty) {
      throw Exception('Password is required');
    }
    if (name.length < 2) {
      throw Exception('Name must be at least 2 characters long');
    }
    if (!email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters long');
    }

    // Simulate email already exists error
    if (email == 'existing@test.com') {
      throw Exception('An account with this email already exists');
    }

    return User(
      name: name,
      email: email,
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }
}
