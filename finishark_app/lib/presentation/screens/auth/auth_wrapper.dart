// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../main_container.dart';
import 'login_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    print('\nAuthWrapper BUILD CALLED');
    
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        print('[AuthWrapper Consumer] Rebuilding...');
        print('[AuthWrapper] isInitialized: ${authProvider.isInitialized}');
        print('[AuthWrapper] isAuthenticated: ${authProvider.isAuthenticated}');
        print('[AuthWrapper] isLoading: ${authProvider.isLoading}');
        print('[AuthWrapper] currentUser: ${authProvider.currentUser?.username}');

        // Still loading/initializing
        if (!authProvider.isInitialized) {
          print('[AuthWrapper] Decision: Showing LOADING (not initialized)');
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Check authentication state
        if (authProvider.isAuthenticated) {
          print('[AuthWrapper] Decision: Showing HOME SCREEN (authenticated)');
          return const MainContainer();
        } else {
          print('[AuthWrapper] Decision: Showing LOGIN SCREEN (not authenticated)');
          return const LoginScreen();
        }
      },
    );
  }
}