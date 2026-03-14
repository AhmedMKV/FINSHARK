
class ApiConstants {

  static const String baseUrl = 'https://localhost:7100';
  

  
  // API Version
  static const String apiVersion = 'api';
  
  // Timeout durations
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  //  AUTHENTICATION ENDPOINTS 
  static const String authBase = '$apiVersion/account';
  static const String login = '$authBase/login';
  static const String register = '$authBase/register';
  
 
  static const String stockBase = '$apiVersion/stock';
  
  /// GET /api/stock - Get all stocks

  static String getAllStocks({
    String? symbol,
    String? companyName,
    String? sortBy,
    bool? isDescending,
    int? pageNumber,
    int? pageSize,
  }) {
    final params = <String, String>{};
    
    if (symbol != null) params['Symbol'] = symbol;
    if (companyName != null) params['CompanyName'] = companyName;
    if (sortBy != null) params['SortBy'] = sortBy;
    if (isDescending != null) params['IsDescending'] = isDescending.toString();
    if (pageNumber != null) params['PageNumber'] = pageNumber.toString();
    if (pageSize != null) params['PageSize'] = pageSize.toString();
    
    final query = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    
    return query.isEmpty ? stockBase : '$stockBase?$query';
  }
  
  /// GET /api/stock/{id} - Get stock by ID
  static String getStockById(int id) => '$stockBase/$id';
  
  /// POST /api/stock - Create new stock
  static const String createStock = stockBase;
  
  /// PUT /api/stock/{id} - Update stock
  static String updateStock(int id) => '$stockBase/$id';
  
  /// DELETE /api/stock/{id} - Delete stock
  static String deleteStock(int id) => '$stockBase/$id';
  
  // Comment Endpoints
  static const String commentBase = '$apiVersion/comments';
  
  /// GET /api/comments - Get all comments
  static const String getAllComments = commentBase;
  
  /// GET /api/comments/{id} - Get comment by ID
  static String getCommentById(int id) => '$commentBase/$id';
  
  /// POST /api/comments/{stockId} - Create comment for stock
  static String createComment(int stockId) => '$commentBase/$stockId';
  
  /// PUT /api/comments/{id} - Update comment
  static String updateComment(int id) => '$commentBase/$id';
  
  /// DELETE /api/comments/{id} - Delete comment
  static String deleteComment(int id) => '$commentBase/$id';
  
//Portfolio Endpoints
  static const String portfolioBase = '$apiVersion/portfolio';
  
  /// GET /api/portfolio - Get user's portfolio 
  static const String getUserPortfolio = portfolioBase;
  
  /// POST /api/portfolio?Symbol={symbol} - Add stock to portfolio 
  static String addToPortfolio(String symbol) => 
      '$portfolioBase?Symbol=${Uri.encodeComponent(symbol)}';
  
  /// DELETE /api/portfolio?Symbol={symbol} - Remove from portfolio 
  static String removeFromPortfolio(String symbol) => 
      '$portfolioBase?Symbol=${Uri.encodeComponent(symbol)}';
  
  
  /// Get headers without authentication
  static Map<String, String> get defaultHeaders => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  /// Get headers with authentication token
  static Map<String, String> getAuthHeaders(String token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };
}