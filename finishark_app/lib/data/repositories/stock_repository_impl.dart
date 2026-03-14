import 'package:dio/dio.dart';
import '../data_sources/api_client.dart';
import '../models/stock_model.dart';

class StockRepository {
  final ApiClient _apiClient;

  StockRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  /// Get all stocks with pagination and filtering
  Future<List<StockModel>> getAllStocks({
    int pageNumber = 1,
    int pageSize = 20,
    String? symbol,
    String? companyName,
    String? sortBy,
    bool isDescending = false,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'PageNumber': pageNumber,
        'PageSize': pageSize,
      };

      if (symbol != null && symbol.isNotEmpty) {
        queryParams['Symbol'] = symbol;
      }
      if (companyName != null && companyName.isNotEmpty) {
        queryParams['CompanyName'] = companyName;
      }
      if (sortBy != null && sortBy.isNotEmpty) {
        queryParams['SortBy'] = sortBy;
        queryParams['IsDescending'] = isDescending;
      }

      final response = await _apiClient.dio.get(
        '/api/stock',
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data;
      return data.map((json) => StockModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch stocks: ${e.toString()}');
    }
  }

  /// Get stock by ID
  Future<StockModel> getStockById(int id) async {
    try {
      final response = await _apiClient.dio.get('/api/stock/$id');
      return StockModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch stock: ${e.toString()}');
    }
  }

  /// Create a new stock
  Future<StockModel> createStock(CreateStockRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        '/api/stock',
        data: request.toJson(),
      );
      return StockModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to create stock: ${e.toString()}');
    }
  }

  /// Update an existing stock
  Future<StockModel> updateStock(int id, UpdateStockRequest request) async {
    try {
      final response = await _apiClient.dio.put(
        '/api/stock/$id',
        data: request.toJson(),
      );
      return StockModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to update stock: ${e.toString()}');
    }
  }

  /// Delete a stock
  Future<void> deleteStock(int id) async {
    try {
      await _apiClient.dio.delete('/api/stock/$id');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to delete stock: ${e.toString()}');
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