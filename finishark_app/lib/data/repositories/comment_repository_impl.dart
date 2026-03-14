import 'package:dio/dio.dart';
import '../data_sources/api_client.dart';
import '../models/comment_model.dart';

class CommentRepository {
  final ApiClient _apiClient;

  CommentRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  /// Get all comments
  Future<List<CommentModel>> getAllComments() async {
    try {
      final response = await _apiClient.dio.get('/api/comments');
      final List<dynamic> data = response.data;
      return data.map((json) => CommentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch comments: ${e.toString()}');
    }
  }

  /// Get comment by ID
  Future<CommentModel> getCommentById(int id) async {
    try {
      final response = await _apiClient.dio.get('/api/comments/$id');
      return CommentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch comment: ${e.toString()}');
    }
  }

  /// Create a new comment for a stock
  Future<CommentModel> createComment(int stockId, CreateCommentRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        '/api/comments/$stockId',
        data: request.toJson(),
      );
      return CommentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to create comment: ${e.toString()}');
    }
  }

  /// Update a comment (only if user owns it)
  Future<CommentModel> updateComment(int id, UpdateCommentRequest request) async {
    try {
      final response = await _apiClient.dio.put(
        '/api/comments/$id',
        data: request.toJson(),
      );
      return CommentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to update comment: ${e.toString()}');
    }
  }

  /// Delete a comment (only if user owns it)
  Future<void> deleteComment(int id) async {
    try {
      await _apiClient.dio.delete('/api/comments/$id');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to delete comment: ${e.toString()}');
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
          return 'Comment not found.';
        } else if (e.response?.statusCode == 400) {
          final message = e.response?.data?.toString() ?? 'Invalid request';
          return 'Bad request: $message';
        } else if (e.response?.statusCode == 401) {
          return 'Unauthorized. Please login again.';
        } else if (e.response?.statusCode == 403) {
          return 'Forbidden. You can only modify your own comments.';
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