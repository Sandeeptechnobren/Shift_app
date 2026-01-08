// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PackageModel _$PackageModelFromJson(Map<String, dynamic> json) =>
    _PackageModel(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: json['amount'] as num,
      duration: json['duration'] as String,
      imageUrl: json['imageUrl'] as String,
      descriptions: (json['descriptions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      status: json['status'] as String,
      currentPrice: json['currentPrice'] as String,
      hasDiscount: json['hasDiscount'] as bool,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$PackageModelToJson(_PackageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'amount': instance.amount,
      'duration': instance.duration,
      'imageUrl': instance.imageUrl,
      'descriptions': instance.descriptions,
      'status': instance.status,
      'currentPrice': instance.currentPrice,
      'hasDiscount': instance.hasDiscount,
      'createdAt': instance.createdAt,
    };
