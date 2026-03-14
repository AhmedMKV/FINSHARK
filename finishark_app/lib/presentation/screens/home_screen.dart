import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/providers/stock_provider.dart';
import '../../../domain/providers/portfolio_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../widgets/gradient_container.dart';
import '../widgets/stock_card.dart';
import '../screens/stock/stock_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load stocks when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final stockProvider = Provider.of<StockProvider>(context, listen: false);
      stockProvider.loadStocks(reset: true);
    });
    
    // Setup search listener
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    // Debounce search to avoid too many API calls
    Future.delayed(const Duration(milliseconds: 500), () {
      final stockProvider = Provider.of<StockProvider>(context, listen: false);
      if (_searchController.text == stockProvider.searchQuery) return;
      
      stockProvider.searchStocks(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      colors: [
        AppConstants.blue1, // Deep Blue
        AppConstants.teal1, // Deep Teal
      ],
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            'FINISHARK',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: const Offset(0, 2),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppConstants.blue2.withOpacity(0.9), // Vibrant Blue
                  AppConstants.blue3.withOpacity(0.9), // Light Blue
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () async {
                final authProvider = Provider.of<AuthProvider>(context, listen: false);
                await authProvider.logout();
              },
            ),
          ],
        ),
      body: SafeArea(
        child: Consumer<StockProvider>(
          builder: (context, stockProvider, child) {
            return Column(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppConstants.cardBackground,
                      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius * 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: AppConstants.blue2.withOpacity(0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(
                        color: AppConstants.blue2.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search stocks by symbol...',
                        prefixIcon: Icon(Icons.search, color: AppConstants.blue2),
                        suffixIcon: stockProvider.searchQuery.isNotEmpty
                            ? IconButton(
                                icon: Icon(Icons.clear, color: AppConstants.textSecondary),
                                onPressed: () {
                                  _searchController.clear();
                                  stockProvider.clearSearch();
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        hintStyle: TextStyle(color: AppConstants.textSecondary),
                      ),
                    ),
                  ),
                ),
                
                // Search Results Info
                if (stockProvider.searchQuery.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                    child: Row(
                      children: [
                        Text(
                          'Results for "${stockProvider.searchQuery}"',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppConstants.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${stockProvider.stocks.length} stocks',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppConstants.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                
                const SizedBox(height: 8),
                
                // Stock Grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                    child: () {
                    if (stockProvider.isLoading && stockProvider.stocks.isEmpty) {
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(AppConstants.blue2),
                        ),
                      );
                    }
                    
                    if (stockProvider.errorMessage != null) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 64,
                              color: AppConstants.red1,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Error loading stocks',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppConstants.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              stockProvider.errorMessage!,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppConstants.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                stockProvider.loadStocks(reset: true);
                                stockProvider.clearError();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppConstants.blue2,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }
                    
                    if (stockProvider.stocks.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: AppConstants.textLight,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              stockProvider.searchQuery.isNotEmpty
                                  ? 'No stocks found for "${stockProvider.searchQuery}"'
                                  : 'No stocks available',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppConstants.textSecondary,
                              ),
                            ),
                            if (stockProvider.searchQuery.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: ElevatedButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    stockProvider.clearSearch();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppConstants.blue2,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  ),
                                  child: const Text('Clear Search'),
                                ),
                              ),
                          ],
                        ),
                      );
                    }
                    
                    return NotificationListener<ScrollNotification>(
                      onNotification: (ScrollNotification scrollInfo) {
                        if (!stockProvider.isLoadingMore &&
                            stockProvider.hasMore &&
                            scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
                          stockProvider.loadMoreStocks();
                        }
                        return false;
                      },
                      child: RefreshIndicator(
                        onRefresh: () async {
                          await stockProvider.loadStocks(reset: true);
                        },
                        color: AppConstants.blue2,
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: stockProvider.stocks.length + (stockProvider.hasMore ? 1 : 0),
                          padding: const EdgeInsets.only(bottom: 16),
                          itemBuilder: (context, index) {
                            if (index == stockProvider.stocks.length && stockProvider.hasMore) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(AppConstants.blue2),
                                  ),
                                ),
                              );
                            }
                            
                            final stock = stockProvider.stocks[index];
                            return StockCard(
                              stock: stock,
                              onDetails: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => StockDetailScreen(stockId: stock.id),
                                  ),
                                );
                              },
                              onPurchase: () {
                                _showPurchaseDialog(context, stock);
                              },
                            );
                          },
                        ),
                      ),
                    );
                  }(),
                ),
            )],
            );
          },
        ),
      ),
      ),
    );
  }

  void _showPurchaseDialog(BuildContext context, stock) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Purchase ${stock.symbol}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Company: ${stock.companyName}'),
            Text('Price: \$${stock.purchase.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            Consumer<PortfolioProvider>(
              builder: (context, portfolioProvider, child) {
                final isInPortfolio = portfolioProvider.isStockInPortfolioLocal(stock.symbol);
                
                if (isInPortfolio) {
                  return const Text(
                    'This stock is already in your portfolio.',
                    style: TextStyle(color: Colors.orange),
                  );
                } else {
                  return const Text(
                    'Add this stock to your portfolio?',
                    style: TextStyle(color: Colors.grey),
                  );
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          Consumer<PortfolioProvider>(
            builder: (context, portfolioProvider, child) {
              final isInPortfolio = portfolioProvider.isStockInPortfolioLocal(stock.symbol);
              
              if (isInPortfolio) {
                return ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Already in Portfolio'),
                );
              } else {
                return ElevatedButton(
                  onPressed: portfolioProvider.isAddingStock
                      ? null
                      : () async {
                          Navigator.pop(context);
                          
                          final success = await portfolioProvider.addToPortfolio(stock.symbol);
                          
                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${stock.symbol} added to your portfolio!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(portfolioProvider.errorMessage ?? 'Failed to add stock'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                  child: portfolioProvider.isAddingStock
                      ? const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text('Adding...'),
                          ],
                        )
                      : const Text('Add to Portfolio'),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}


