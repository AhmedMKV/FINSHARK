import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

/// User model matching the backend NewUserDto (returned after login/register)
@JsonSerializable()
class UserModel {
  final String username;
  final String email;
  final String token;

  UserModel({
    required this.username,
    required this.email,
    required this.token,
  });

  /// Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Convert to JSON
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Create a copy with some fields replaced
  UserModel copyWith({
    String? username,
    String? email,
    String? token,
  }) {
    return UserModel(
      username: username ?? this.username,
      email: email ?? this.email,
      token: token ?? this.token,
    );
  }
}

/// Login request model matching the backend LoginDto
@JsonSerializable()
class LoginRequest {
  final String username;
  final String password;

  LoginRequest({
    required this.username,
    required this.password,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

/// Register request model matching the backend RegisterDto
@JsonSerializable()
class RegisterRequest {
  final String username;
  final String email;
  final String password;

  RegisterRequest({
    required this.username,
    required this.email,
    required this.password,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}