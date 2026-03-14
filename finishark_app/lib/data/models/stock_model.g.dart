// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockModel _$StockModelFromJson(Map<String, dynamic> json) => StockModel(
  id: (json['id'] as num).toInt(),
  symbol: json['symbol'] as String,
  companyName: json['companyName'] as String,
  purchase: (json['purchase'] as num).toDouble(),
  lastDiv: (json['lastDiv'] as num).toDouble(),
  industry: json['industry'] as String,
  marketCap: (json['marketCap'] as num).toInt(),
  comments: (json['comments'] as List<dynamic>?)
      ?.map((e) => CommentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$StockModelToJson(StockModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'companyName': instance.companyName,
      'purchase': instance.purchase,
      'lastDiv': instance.lastDiv,
      'industry': instance.industry,
      'marketCap': instance.marketCap,
      'comments': instance.comments?.map((e) => e.toJson()).toList(),
    };

CreateStockRequest _$CreateStockRequestFromJson(Map<String, dynamic> json) =>
    CreateStockRequest(
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
      purchase: (json['purchase'] as num).toDouble(),
      lastDiv: (json['lastDiv'] as num).toDouble(),
      industry: json['industry'] as String,
      marketCap: (json['marketCap'] as num).toInt(),
    );

Map<String, dynamic> _$CreateStockRequestToJson(CreateStockRequest instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'companyName': instance.companyName,
      'purchase': instance.purchase,
      'lastDiv': instance.lastDiv,
      'industry': instance.industry,
      'marketCap': instance.marketCap,
    };

UpdateStockRequest _$UpdateStockRequestFromJson(Map<String, dynamic> json) =>
    UpdateStockRequest(
      symbol: json['symbol'] as String?,
      companyName: json['companyName'] as String?,
      purchase: (json['purchase'] as num?)?.toDouble(),
      lastDiv: (json['lastDiv'] as num?)?.toDouble(),
      industry: json['industry'] as String?,
      marketCap: (json['marketCap'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UpdateStockRequestToJson(UpdateStockRequest instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'companyName': instance.companyName,
      'purchase': instance.purchase,
      'lastDiv': instance.lastDiv,
      'industry': instance.industry,
      'marketCap': instance.marketCap,
    };
