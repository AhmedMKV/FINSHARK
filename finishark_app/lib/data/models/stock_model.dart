import 'package:json_annotation/json_annotation.dart';
import 'comment_model.dart';

part 'stock_model.g.dart';

/// Stock model matching the backend StockDto
@JsonSerializable(explicitToJson: true)
class StockModel {
  final int id;
  final String symbol;
  final String companyName;
  final double purchase;
  final double lastDiv;
  final String industry;
  final int marketCap;
  final List<CommentModel>? comments;

  StockModel({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.purchase,
    required this.lastDiv,
    required this.industry,
    required this.marketCap,
    this.comments,
  });

  /// Create from JSON
  factory StockModel.fromJson(Map<String, dynamic> json) =>
      _$StockModelFromJson(json);

  /// Convert to JSON
  Map<String, dynamic> toJson() => _$StockModelToJson(this);

  /// Create a copy with some fields replaced
  StockModel copyWith({
    int? id,
    String? symbol,
    String? companyName,
    double? purchase,
    double? lastDiv,
    String? industry,
    int? marketCap,
    List<CommentModel>? comments,
  }) {
    return StockModel(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      purchase: purchase ?? this.purchase,
      lastDiv: lastDiv ?? this.lastDiv,
      industry: industry ?? this.industry,
      marketCap: marketCap ?? this.marketCap,
      comments: comments ?? this.comments,
    );
  }
}

/// Request model for creating a stock (matches CreateStockRequestDto)
@JsonSerializable()
class CreateStockRequest {
  final String symbol;
  final String companyName;
  final double purchase;
  final double lastDiv;
  final String industry;
  final int marketCap;

  CreateStockRequest({
    required this.symbol,
    required this.companyName,
    required this.purchase,
    required this.lastDiv,
    required this.industry,
    required this.marketCap,
  });

  factory CreateStockRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateStockRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateStockRequestToJson(this);
}

/// Request model for updating a stock (matches UpdateStockRequestDto)
@JsonSerializable()
class UpdateStockRequest {
  final String? symbol;
  final String? companyName;
  final double? purchase;
  final double? lastDiv;
  final String? industry;
  final int? marketCap;

  UpdateStockRequest({
    this.symbol,
    this.companyName,
    this.purchase,
    this.lastDiv,
    this.industry,
    this.marketCap,
  });

  factory UpdateStockRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateStockRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateStockRequestToJson(this);
}