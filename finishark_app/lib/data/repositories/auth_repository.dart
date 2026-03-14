import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../data_sources/api_client.dart';
import '../models/auth_models.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final FlutterSecureStorage _secureStorage;

  AuthRepository({
    required ApiClient apiClient,
    required FlutterSecureStorage secureStorage,
  })  : _apiClient = apiClient,
        _secureStorage = secureStorage;

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        '/api/account/login',
        data: request.toJson(),
      );
      
      final authResponse = AuthResponse.fromJson(response.data);
      
      // Store token securely
      await _secureStorage.write(
        key: 'auth_token',
        value: authResponse.token,
      );
      
      // Store user info
      await _secureStorage.write(
        key: 'user_username',
        value: authResponse.username,
      );
      await _secureStorage.write(
        key: 'user_email',
        value: authResponse.email,
      );
      await _secureStorage.write(
        key: 'user_roles',
        value: authResponse.roles.join(','),
      );
      
      return authResponse;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        '/api/account/register',
        data: request.toJson(),
      );
      
      final authResponse = AuthResponse.fromJson(response.data);
      
      // Store token securely
      await _secureStorage.write(
        key: 'auth_token',
        value: authResponse.token,
      );
      
      // Store user info
      await _secureStorage.write(
        key: 'user_username',
        value: authResponse.username,
      );
      await _secureStorage.write(
        key: 'user_email',
        value: authResponse.email,
      );
      await _secureStorage.write(
        key: 'user_roles',
        value: authResponse.roles.join(','),
      );
      
      return authResponse;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    try {
      // Clear stored authentication data
      await _secureStorage.delete(key: 'auth_token');
      await _secureStorage.delete(key: 'user_username');
      await _secureStorage.delete(key: 'user_email');
    } catch (e) {
      throw Exception('Logout failed: ${e.toString()}');
    }
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  Future<User?> getCurrentUser() async {
    try {
      final username = await _secureStorage.read(key: 'user_username');
      final email = await _secureStorage.read(key: 'user_email');
      final roles = await _secureStorage.read(key: 'user_roles');
      
      if (username != null && email != null) {
        return User(
          username: username,
          email: email,
          roles: roles != null ? roles.split(',') : ['User'],
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null;
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet connection.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Server timeout. Please try again later.';
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 401) {
          return 'Invalid username or password.';
        } else if (e.response?.statusCode == 400) {
          final message = e.response?.data?.toString() ?? 'Invalid request';
          return 'Bad request: $message';
        } else {
          return 'Server error: ${e.response?.statusCode}';
        }
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.unknown:
        return 'Network error. Please check your connection.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}
