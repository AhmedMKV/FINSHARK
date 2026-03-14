import 'package:dio/dio.dart';
import '../data_sources/api_client.dart';
import '../models/stock_model.dart';

class PortfolioRepository {
  final ApiClient _apiClient;

  PortfolioRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  /// Get user's portfolio (returns List<Stock>)
  Future<List<StockModel>> getUserPortfolio() async {
    try {
      final response = await _apiClient.dio.get('/api/portfolio');
      final List<dynamic> data = response.data;
      return data.map((json) => StockModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch portfolio: ${e.toString()}');
    }
  }

  /// Add stock to portfolio
  Future<bool> addToPortfolio(String symbol) async {
    try {
      final response = await _apiClient.dio.post(
        '/api/portfolio',
        queryParameters: {'Symbol': symbol},
      );
      return response.statusCode == 201; // Created
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to add to portfolio: ${e.toString()}');
    }
  }

  /// Remove stock from portfolio
  Future<bool> removeFromPortfolio(String symbol) async {
    try {
      final response = await _apiClient.dio.delete(
        '/api/portfolio',
        queryParameters: {'Symbol': symbol},
      );
      return response.statusCode == 200; // OK
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to remove from portfolio: ${e.toString()}');
    }
  }

  /// Check if stock is in user's portfolio
  Future<bool> isStockInPortfolio(String symbol) async {
    try {
      final portfolio = await getUserPortfolio();
      return portfolio.any((stock) => stock.symbol.toLowerCase() == symbol.toLowerCase());
    } catch (e) {
      throw Exception('Failed to check portfolio: ${e.toString()}');
    }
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
        if (e.response?.statusCode == 404) {
          return 'Stock not found.';
        } else if (e.response?.statusCode == 400) {
          final message = e.response?.data?.toString() ?? 'Invalid request';
          if (message.toLowerCase().contains('same stock')) {
            return 'This stock is already in your portfolio.';
          } else if (message.toLowerCase().contains('not in your portfolio')) {
            return 'This stock is not in your portfolio.';
          }
          return 'Bad request: $message';
        } else if (e.response?.statusCode == 401) {
          return 'Unauthorized. Please login again.';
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