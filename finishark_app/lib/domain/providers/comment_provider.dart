import 'package:flutter/material.dart';
import '../../data/models/comment_model.dart';
import '../../data/repositories/comment_repository_impl.dart';

class CommentProvider extends ChangeNotifier {
  final CommentRepository _commentRepository;

  CommentProvider({required CommentRepository commentRepository})
      : _commentRepository = commentRepository;

  // State variables
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Create a new comment
  Future<CommentModel?> createComment(int stockId, CreateCommentRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final comment = await _commentRepository.createComment(stockId, request);
      notifyListeners();
      return comment;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    } finally {
      _setLoading(false);
    }
  }

  /// Update a comment
  Future<CommentModel?> updateComment(int id, UpdateCommentRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final comment = await _commentRepository.updateComment(id, request);
      notifyListeners();
      return comment;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    } finally {
      _setLoading(false);
    }
  }

  /// Delete a comment
  Future<bool> deleteComment(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _commentRepository.deleteComment(id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Clear error message
  void clearError() {
    _clearError();
    notifyListeners();
  }

  /// Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}
