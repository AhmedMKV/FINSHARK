import 'package:json_annotation/json_annotation.dart';
import 'stock_model.dart';

part 'portfolio_model.g.dart';

/// Portfolio model
/// Note: Based on your backend, the GetUserPortfolio endpoint returns List<Stock>
/// But the Portfolio entity itself has this structure
@JsonSerializable(explicitToJson: true)
class PortfolioModel {
  final String appUserId;
  final int stockID;
  final StockModel? stock;

  PortfolioModel({
    required this.appUserId,
    required this.stockID,
    this.stock,
  });

  /// Create from JSON
  factory PortfolioModel.fromJson(Map<String, dynamic> json) =>
      _$PortfolioModelFromJson(json);

  /// Convert to JSON
  Map<String, dynamic> toJson() => _$PortfolioModelToJson(this);

  /// Create a copy with some fields replaced
  PortfolioModel copyWith({
    String? appUserId,
    int? stockID,
    StockModel? stock,
  }) {
    return PortfolioModel(
      appUserId: appUserId ?? this.appUserId,
      stockID: stockID ?? this.stockID,
      stock: stock ?? this.stock,
    );
  }
}


class PortfolioResponse {
  final List<StockModel> stocks;

  PortfolioResponse({required this.stocks});

  factory PortfolioResponse.fromJson(List<dynamic> json) {
    return PortfolioResponse(
      stocks: json.map((item) => StockModel.fromJson(item)).toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return stocks.map((stock) => stock.toJson()).toList();
  }
}


class AddToPortfolioRequest {
  final String symbol;

  AddToPortfolioRequest({required this.symbol});

  Map<String, String> toQueryParams() {
    return {'Symbol': symbol};
  }
}


class RemoveFromPortfolioRequest {
  final String symbol;

  RemoveFromPortfolioRequest({required this.symbol});

  Map<String, String> toQueryParams() {
    return {'Symbol': symbol};
  }
}