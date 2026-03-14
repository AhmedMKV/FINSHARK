// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/stock_model.dart';
import '../../domain/providers/portfolio_provider.dart';

class StockCard extends StatelessWidget {
  final StockModel stock;
  final VoidCallback onDetails;
  final VoidCallback onPurchase;

  const StockCard({
    super.key,
    required this.stock,
    required this.onDetails,
    required this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppConstants.blue2, 
            AppConstants.purple2
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius * 1.5),
        boxShadow: [
          BoxShadow(
            color: AppConstants.blue2.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: AppConstants.purple2.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stock Symbol and Company Name
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stock.symbol,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        stock.companyName,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppConstants.green2.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'STOCK',
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Info Rows
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildInfoRow('Price', '\$${stock.purchase.toStringAsFixed(2)}'),
                  _buildInfoRow('Dividend', '\$${stock.lastDiv.toStringAsFixed(2)}'),
                  _buildInfoRow('Market Cap', _formatMarketCap(stock.marketCap)),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppConstants.blue3, 
                          AppConstants.blue1,                         ],
                      ),
                      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                      boxShadow: [
                        BoxShadow(
                          color: AppConstants.blue3.withOpacity(0.4),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onDetails,
                        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.info_outline, size: 14, color: Colors.white),
                              const SizedBox(width: 3),
                              const Text('Details', style: TextStyle(color: Colors.white, fontSize: 11)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Consumer<PortfolioProvider>(
                    builder: (context, portfolioProvider, child) {
                      final isInPortfolio = portfolioProvider.isStockInPortfolioLocal(stock.symbol);
                      
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isInPortfolio 
                                ? [AppConstants.textLight, AppConstants.textSecondary]
                                : [AppConstants.green2, AppConstants.green1],
                          ),
                          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                          boxShadow: [
                            BoxShadow(
                              color: (isInPortfolio ? AppConstants.textSecondary : AppConstants.green2).withOpacity(0.4),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: portfolioProvider.isAddingStock ? null : onPurchase,
                            borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  portfolioProvider.isAddingStock
                                      ? const SizedBox(
                                          width: 12,
                                          height: 12,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Icon(
                                          isInPortfolio ? Icons.check : Icons.shopping_cart_outlined,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                  const SizedBox(width: 3),
                                  Flexible(
                                    child: Text(
                                      portfolioProvider.isAddingStock
                                          ? 'Add...'
                                          : (isInPortfolio ? 'Added' : 'Buy'),
                                      style: const TextStyle(color: Colors.white, fontSize: 11),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    Color iconColor;
    IconData icon;
    
    if (label == 'Price') {
      iconColor = AppConstants.green3;
      icon = Icons.attach_money;
    } else if (label == 'Dividend') {
      iconColor = AppConstants.orange2;
      icon = Icons.trending_up;
    } else {
      iconColor = AppConstants.teal2;
      icon = Icons.business;
    }
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 16, color: iconColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$label:',
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white70,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatMarketCap(int marketCap) {
    if (marketCap >= 1000000000) {
      return '${(marketCap / 1000000000).toStringAsFixed(1)}B';
    } else if (marketCap >= 1000000) {
      return '${(marketCap / 1000000).toStringAsFixed(1)}M';
    } else if (marketCap >= 1000) {
      return '${(marketCap / 1000).toStringAsFixed(1)}K';
    } else {
      return marketCap.toString();
    }
  }
}
