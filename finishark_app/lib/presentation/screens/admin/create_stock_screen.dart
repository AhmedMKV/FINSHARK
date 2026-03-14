import 'package:finishark_app/core/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../domain/providers/stock_provider.dart';
import '../../widgets/gradient_container.dart';


class CreateStockScreen extends StatefulWidget {
  const CreateStockScreen({super.key});

  @override
  State<CreateStockScreen> createState() => _CreateStockScreenState();
}

class _CreateStockScreenState extends State<CreateStockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _symbolController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _purchaseController = TextEditingController();
  final _marketCapController = TextEditingController();
  final _lastDivController = TextEditingController();
  final _industryController = TextEditingController();

  @override
  void dispose() {
    _symbolController.dispose();
    _companyNameController.dispose();
    _purchaseController.dispose();
    _marketCapController.dispose();
    _lastDivController.dispose();
    _industryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            'Create Stock',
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
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: GradientContainer(
            colors: [
              AppConstants.green1.withOpacity(0.9),
              AppConstants.blue2.withOpacity(0.9), 
            ],
            child: Container(),
          ),
          foregroundColor: Colors.white,
        ),
      body: Consumer<StockProvider>(
        builder: (context, stockProvider, child) {
          return Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Symbol
                          TextFormField(
                            controller: _symbolController,
                            decoration: InputDecoration(
                              labelText: 'Stock Symbol',
                              hintText: 'e.g., AAPL',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.code),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a stock symbol';
                              }
                              if (value.trim().length > 10) {
                                return 'Symbol must be 10 characters or less';
                              }
                              return null;
                            },
                            textCapitalization: TextCapitalization.characters,
                          ),
                          const SizedBox(height: 16),

                          // Company Name
                          TextFormField(
                            controller: _companyNameController,
                            decoration: InputDecoration(
                              labelText: 'Company Name',
                              hintText: 'e.g., Apple Inc.',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.business),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a company name';
                              }
                              if (value.trim().length < 2) {
                                return 'Company name must be at least 2 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Purchase Price
                          TextFormField(
                            controller: _purchaseController,
                            decoration: InputDecoration(
                              labelText: 'Purchase Price',
                              hintText: 'e.g., 150.00',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.attach_money),
                            ),
                            keyboardType: TextInputType.numberWithOptions(decimal: true),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a purchase price';
                              }
                              if (double.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              if (double.tryParse(value)! <= 0) {
                                return 'Price must be greater than 0';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Market Cap
                          TextFormField(
                            controller: _marketCapController,
                            decoration: InputDecoration(
                              labelText: 'Market Cap',
                              hintText: 'e.g., 2500000000000',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.trending_up),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter market cap';
                              }
                              if (int.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              if (int.tryParse(value)! <= 0) {
                                return 'Market cap must be greater than 0';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Last Dividend
                          TextFormField(
                            controller: _lastDivController,
                            decoration: InputDecoration(
                              labelText: 'Last Dividend',
                              hintText: 'e.g., 0.96',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.paid),
                            ),
                            keyboardType: TextInputType.numberWithOptions(decimal: true),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter last dividend';
                              }
                              if (double.tryParse(value) == null) {
                                return 'Please enter a valid number';
                              }
                              if (double.tryParse(value)! < 0) {
                                return 'Dividend cannot be negative';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // Industry
                          TextFormField(
                            controller: _industryController,
                            decoration: InputDecoration(
                              labelText: 'Industry',
                              hintText: 'e.g., Technology',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              prefixIcon: const Icon(Icons.category),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter an industry';
                              }
                              if (value.trim().length < 2) {
                                return 'Industry must be at least 2 characters';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),

                          // Error Message
                          if (stockProvider.errorMessage != null)
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.red.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.error, color: Colors.red.shade600, size: 20),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      stockProvider.errorMessage!,
                                      style: TextStyle(color: Colors.red.shade600),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppConstants.green1, 
                            AppConstants.green2, 
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppConstants.green1.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: stockProvider.isLoading ? null : _createStock,
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: stockProvider.isLoading
                                  ? const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Text('Creating...'),
                                      ],
                                    )
                                  : const Text(
                                      'Create Stock',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      );},
      ),
      ),
    );
  }

  Future<void> _createStock() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final stockProvider = Provider.of<StockProvider>(context, listen: false);
    
    final success = await stockProvider.createStock(
      symbol: _symbolController.text.trim().toUpperCase(),
      companyName: _companyNameController.text.trim(),
      purchase: double.parse(_purchaseController.text.trim()),
      marketCap: int.parse(_marketCapController.text.trim()),
      lastDiv: double.parse(_lastDivController.text.trim()),
      industry: _industryController.text.trim(),
    );

    if (success) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Stock created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create stock: ${stockProvider.errorMessage}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
