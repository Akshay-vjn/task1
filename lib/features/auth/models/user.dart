import 'dart:convert';

/// Represents an authenticated user and optional session token.
class User {
  final String name;
  final String email;
  final String? token;

  User({required this.name, required this.email, this.token});

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'token': token,
  };

  factory User.fromJson(Map<String, dynamic> json) =>
      User(name: json['name'], email: json['email'], token: json['token']);

  String toJsonString() => json.encode(toJson());
}
