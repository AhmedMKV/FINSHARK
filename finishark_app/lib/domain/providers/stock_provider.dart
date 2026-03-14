import 'package:finishark_app/data/repositories/stock_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:finishark_app/data/models/stock_model.dart';

import 'package:flutter/foundation.dart';

class StockProvider extends ChangeNotifier {
  final StockRepository _stockRepository;

  StockProvider({required StockRepository stockRepository})
      : _stockRepository = stockRepository;

  // State variables
  List<StockModel> _stocks = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _errorMessage;
  
  // Search and filter state
  String _searchQuery = '';
  String _sortBy = 'Symbol';
  bool _isDescending = false;
  
  // Pagination state
  int _currentPage = 1;
  int _pageSize = 20;
  bool _hasMore = true;

  // Getters
  List<StockModel> get stocks => _stocks;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  bool get isDescending => _isDescending;
  int get currentPage => _currentPage;
  int get pageSize => _pageSize;
  bool get hasMore => _hasMore;

  /// Load stocks with current filters and pagination
  Future<void> loadStocks({bool reset = false}) async {
    if (reset) {
      _currentPage = 1;
      _hasMore = true;
      _stocks.clear();
      _setLoading(true);
    } else {
      
      if (_stocks.isEmpty) {
        _setLoading(true);
      } else {
        _setLoadingMore(true);
      }
    }
    
    _clearError();

    try {
      final newStocks = await _stockRepository.getAllStocks(
        pageNumber: _currentPage,
        pageSize: _pageSize,
        symbol: _searchQuery.isNotEmpty ? _searchQuery : null,
        companyName: null, 
        sortBy: null, 
        isDescending: false,
      );

      if (reset) {
        print('DEBUG: Resetting stocks. New stocks count: ${newStocks.length}');
        _stocks = newStocks;
      } else {
        print('DEBUG: Adding stocks. Current: ${_stocks.length}, New: ${newStocks.length}');
        _stocks.addAll(newStocks);
        print('DEBUG: Total stocks after add: ${_stocks.length}');
      }


      _hasMore = newStocks.length == _pageSize;
      _currentPage++;

      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
      _setLoadingMore(false);
    }
  }

  /// Search stocks
  Future<void> searchStocks(String query) async {
    if (_searchQuery != query) {
      _searchQuery = query;
      await loadStocks(reset: true);
    }
  }

  /// Update sort options
  Future<void> updateSort(String sortBy, bool isDescending) async {
    if (_sortBy != sortBy || _isDescending != isDescending) {
      _sortBy = sortBy;
      _isDescending = isDescending;
      await loadStocks(reset: true);
    }
  }

  /// Load more stocks 
  Future<void> loadMoreStocks() async {
    if (!_isLoading && !_isLoadingMore && _hasMore) {
      await loadStocks(reset: false);
    }
  }

  /// Get stock by ID
  Future<StockModel?> getStockById(int id) async {
    try {
      
      final existingStock = _stocks.cast<StockModel?>().firstWhere(
        (stock) => stock?.id == id, 
        orElse: () => null,
      );
      if (existingStock != null) {
        return existingStock;
      }

      return await _stockRepository.getStockById(id);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// Update a stock
  Future<bool> updateStock(int id, UpdateStockRequest request) async {
    _setLoading(true);
    _clearError();

    try {
      final updatedStock = await _stockRepository.updateStock(id, request);
      
     
      final index = _stocks.indexWhere((stock) => stock.id == id);
      if (index != -1) {
        _stocks[index] = updatedStock;
      }
      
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

  /// Delete a stock
  Future<bool> deleteStock(int id) async {
    _setLoading(true);
    _clearError();

    try {
      await _stockRepository.deleteStock(id);
      
      // Remove from local list
      _stocks.removeWhere((stock) => stock.id == id);
      
      print('Stock deleted successfully: ID $id');
      notifyListeners();
      return true;
    } catch (e) {
      print('Error deleting stock: $e');
      _errorMessage = 'Failed to delete stock: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Clear search
  Future<void> clearSearch() async {
    if (_searchQuery.isNotEmpty) {
      _searchQuery = '';
      await loadStocks(reset: true);
    }
  }

  /// Clear error message
  void clearError() {
    _clearError();
    notifyListeners();
  }

  /// Create a new stock (Admin only)
  Future<bool> createStock({
    required String symbol,
    required String companyName,
    required double purchase,
    required int marketCap,
    required double lastDiv,
    required String industry,
  }) async {
    _setLoading(true);
    _clearError();
    
    try {
      final request = CreateStockRequest(
        symbol: symbol,
        companyName: companyName,
        purchase: purchase,
        marketCap: marketCap,
        lastDiv: lastDiv,
        industry: industry,
      );
      
      final newStock = await _stockRepository.createStock(request);
      
     
      _stocks.insert(0, newStock);
      
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  /// Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setLoadingMore(bool loading) {
    _isLoadingMore = loading;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}
