import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../data/models/auth_models.dart';
import '../../data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository;
  
  AuthProvider({required AuthRepository authRepository})
      : _authRepository = authRepository;

  bool _isLoading = false;
  bool _isAuthenticated = false;
  User? _currentUser;
  String? _errorMessage;
  bool _isInitialized = false;

  // Getters
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  User? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isInitialized => _isInitialized;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  // Initialize authentication state
  Future<void> initializeAuth() async {
    _isLoading = true;
    notifyListeners();
    try {
      debugPrint('[AuthProvider] Starting initialization...');
      final isAuth = await _authRepository.isAuthenticated();
      debugPrint('[AuthProvider] isAuthenticated check result: $isAuth');
      
      if (isAuth) {
        final user = await _authRepository.getCurrentUser();
        debugPrint('[AuthProvider] Current user: ${user?.username}');
        _currentUser = user;
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
        _currentUser = null;
      }
    } catch (e) {
      debugPrint('[AuthProvider] Initialization error: $e');
      _errorMessage = 'Failed to initialize authentication';
      _isAuthenticated = false;
      _currentUser = null;
    } finally {
      _isLoading = false;
      _isInitialized = true;
      debugPrint('[AuthProvider] Initialization complete. isAuthenticated: $_isAuthenticated');
      notifyListeners();
    }
  }

  // Login
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();
    _clearError();
    
    try {
      debugPrint('[AuthProvider] Login attempt for: $username');
      final request = LoginRequest(username: username, password: password);
      final response = await _authRepository.login(request);
      
      debugPrint('[AuthProvider] Login successful for: ${response.username}');
      _currentUser = User(
        username: response.username,
        email: response.email,
        roles: response.roles,
      );
      _isAuthenticated = true;
      
      if (kIsWeb) {
        debugPrint('[AuthProvider] Running on web - waiting for storage to flush...');
        await Future.delayed(const Duration(milliseconds: 500));
      }
      
      _isLoading = false;
      notifyListeners();
      debugPrint('[AuthProvider] Login notified listeners. isAuthenticated: $_isAuthenticated');
      return true;
    } catch (e) {
      debugPrint('[AuthProvider] Login error: $e');
      _errorMessage = e.toString();
      _isAuthenticated = false;
      _currentUser = null;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register(String username, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    _clearError();
    
    try {
      debugPrint('[AuthProvider] Register attempt for: $username');
      final request = RegisterRequest(
        username: username,
        email: email,
        password: password,
      );
      final response = await _authRepository.register(request);
      
      debugPrint('[AuthProvider] Register successful for: ${response.username}');
      _currentUser = User(
        username: response.username,
        email: response.email,
        roles: response.roles,
      );
      _isAuthenticated = true;
      
      if (kIsWeb) {
        debugPrint('[AuthProvider] Running on web - waiting for storage to flush...');
        await Future.delayed(const Duration(milliseconds: 500));
      }
      
      _isLoading = false;
      notifyListeners();
      debugPrint('[AuthProvider] Register notified listeners. isAuthenticated: $_isAuthenticated');
      return true;
    } catch (e) {
      debugPrint('[AuthProvider] Register error: $e');
      _errorMessage = e.toString();
      _isAuthenticated = false;
      _currentUser = null;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      debugPrint('[AuthProvider] Logout initiated');
      await _authRepository.logout();
      _currentUser = null;
      _isAuthenticated = false;
      _clearError();
      debugPrint('[AuthProvider] Logout completed');
    } catch (e) {
      debugPrint('[AuthProvider] Logout error: $e');
      _errorMessage = 'Failed to logout';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _clearError();
    notifyListeners();
  }

  // Private helper methods
  void _clearError() {
    _errorMessage = null;
  }
}