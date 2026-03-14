// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PortfolioModel _$PortfolioModelFromJson(Map<String, dynamic> json) =>
    PortfolioModel(
      appUserId: json['appUserId'] as String,
      stockID: (json['stockID'] as num).toInt(),
      stock: json['stock'] == null
          ? null
          : StockModel.fromJson(json['stock'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PortfolioModelToJson(PortfolioModel instance) =>
    <String, dynamic>{
      'appUserId': instance.appUserId,
      'stockID': instance.stockID,
      'stock': instance.stock?.toJson(),
    };
