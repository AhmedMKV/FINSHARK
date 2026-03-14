
import 'dart:ui';

class AppConstants {
  // App Info
  static const String appName = 'FINISHARK';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userEmailKey = 'user_email';
  static const String usernameKey = 'username';
  static const String isLoggedInKey = 'is_logged_in';


  // Colors 
  static const Color blue1 = Color(0xFF1E40AF); 
  static const Color blue2 = Color(0xFF3B82F6); 
  static const Color blue3 = Color(0xFF60A5FA); 
  static const Color green1 = Color(0xFF059669);
  static const Color green2 = Color(0xFF10B981);
  static const Color green3 = Color(0xFF34D399);
  static const Color purple1 = Color(0xFF7C3AED);
  static const Color purple2 = Color(0xFF8B5CF6);
  static const Color purple3 = Color(0xFFA78BFA);
  static const Color pink1 = Color(0xFFEC4899); 
  static const Color pink2 = Color(0xFFF472B6); 
  static const Color red1 = Color(0xFFDC2626); 
  static const Color orange1 = Color(0xFFEA580C);
  static const Color orange2 = Color(0xFFF97316);
  static const Color teal1 = Color(0xFF0D9488); 
  static const Color teal2 = Color(0xFF14B8A6); 
  
  // Background Colors
  static const Color backgroundLight = Color(0xFFF8FAFC); 
  static const Color backgroundDark = Color(0xFF0F172A); 
  static const Color cardBackground = Color(0xFFFFFFFF); 
  static const Color surfaceColor = Color(0xFFF1F5F9); 
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B); 
  static const Color textSecondary = Color(0xFF64748B); 
  static const Color textLight = Color(0xFF94A3B8); 
  
  // Validation
  static const int minPasswordLength = 10;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 50;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int defaultPageNumber = 1;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 8.0;
  static const double cardElevation = 2.0;
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unauthorizedMessage = 'Unauthorized. Please login again.';
  static const String validationErrorMessage = 'Please check your input.';
  
  // Success Messages
  static const String loginSuccessMessage = 'Login successful!';
  static const String registerSuccessMessage = 'Registration successful!';
  static const String stockCreatedMessage = 'Stock created successfully!';
  static const String commentCreatedMessage = 'Comment added successfully!';
  static const String portfolioAddedMessage = 'Added to portfolio!';
  static const String portfolioRemovedMessage = 'Removed from portfolio!';
  
  // Routes (will be used with go_router)
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/';
  static const String stocksRoute = '/stocks';
  static const String stockDetailRoute = '/stocks/:id';
  static const String createStockRoute = '/stocks/create';
  static const String portfolioRoute = '/portfolio';
  static const String profileRoute = '/profile';
}