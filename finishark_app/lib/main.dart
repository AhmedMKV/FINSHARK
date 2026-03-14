import 'package:finishark_app/core/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'data/data_sources/api_client.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/stock_repository_impl.dart';
import 'data/repositories/comment_repository_impl.dart';
import 'data/repositories/portfolio_repository_impl.dart';
import 'domain/providers/auth_provider.dart';
import 'domain/providers/stock_provider.dart';
import 'domain/providers/comment_provider.dart';
import 'domain/providers/portfolio_provider.dart';
import 'presentation/screens/auth/auth_wrapper.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<FlutterSecureStorage>(
          create: (_) => const FlutterSecureStorage(),
        ),
        Provider<ApiClient>(
          create: (context) => ApiClient(
            secureStorage: context.read<FlutterSecureStorage>(),
          ),
        ),
        Provider<AuthRepository>(
          create: (context) => AuthRepository(
            apiClient: context.read<ApiClient>(),
            secureStorage: context.read<FlutterSecureStorage>(),
          ),
        ),
        Provider<StockRepository>(
          create: (context) => StockRepository(
            apiClient: context.read<ApiClient>(),
          ),
        ),
        Provider<PortfolioRepository>(
          create: (context) => PortfolioRepository(
            apiClient: context.read<ApiClient>(),
          ),
        ),
        ChangeNotifierProvider<PortfolioProvider>(
          create: (context) => PortfolioProvider(
            portfolioRepository: context.read<PortfolioRepository>(),
          ),
        ),
        Provider<CommentRepository>(
          create: (context) => CommentRepository(
            apiClient: context.read<ApiClient>(),
          ),
        ),
        ChangeNotifierProvider<CommentProvider>(
          create: (context) => CommentProvider(
            commentRepository: context.read<CommentRepository>(),
          ),
        ),
        ChangeNotifierProvider<StockProvider>(
          create: (context) => StockProvider(
            stockRepository: context.read<StockRepository>(),
          ),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) {
            final provider = AuthProvider(
              authRepository: context.read<AuthRepository>(),
            );
            debugPrint('[main.dart] AuthProvider created, starting initialization...');
            provider.initializeAuth();
            return provider;
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'FINISHARK',
        theme: ThemeData(
          fontFamily: 'Arial',
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppConstants.green1, 
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Colors.black87,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.green1, 
              foregroundColor: Colors.white,
              elevation: 2,
            ),
          ),
        ),
        home: const AuthWrapper(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
        },
      ),
    );
  }
}