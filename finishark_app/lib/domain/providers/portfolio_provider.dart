import 'package:flutter/material.dart';
import '../../data/models/stock_model.dart';
import '../../data/repositories/portfolio_repository_impl.dart';

class PortfolioProvider extends ChangeNotifier {
  final PortfolioRepository _portfolioRepository;

  PortfolioProvider({required PortfolioRepository portfolioRepository})
      : _portfolioRepository = portfolioRepository;

  // State variables
  List<StockModel> _portfolio = [];
  bool _isLoading = false;
  bool _isAddingStock = false;
  String? _errorMessage;

  // Getters
  List<StockModel> get portfolio => _portfolio;
  bool get isLoading => _isLoading;
  bool get isAddingStock => _isAddingStock;
  String? get errorMessage => _errorMessage;

  /// Load user's portfolio
  Future<void> loadPortfolio() async {
    _setLoading(true);
    _clearError();

    try {
      _portfolio = await _portfolioRepository.getUserPortfolio();
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  /// Add stock to portfolio
  Future<bool> addToPortfolio(String symbol) async {
    _setAddingStock(true);
    _clearError();

    try {
      final success = await _portfolioRepository.addToPortfolio(symbol);
      if (success) {
     
        await loadPortfolio();
      }
      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setAddingStock(false);
    }
  }

  /// Remove stock from portfolio
  Future<bool> removeFromPortfolio(String symbol) async {
    _setLoading(true);
    _clearError();

    try {
      final success = await _portfolioRepository.removeFromPortfolio(symbol);
      if (success) {
        _portfolio.removeWhere((stock) => stock.symbol.toLowerCase() == symbol.toLowerCase());
      }
      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Check if stock is in portfolio
  Future<bool> isStockInPortfolio(String symbol) async {
    try {
      return await _portfolioRepository.isStockInPortfolio(symbol);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Check if stock is currently in portfolio 
  bool isStockInPortfolioLocal(String symbol) {
    return _portfolio.any((stock) => stock.symbol.toLowerCase() == symbol.toLowerCase());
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

  void _setAddingStock(bool adding) {
    _isAddingStock = adding;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}
