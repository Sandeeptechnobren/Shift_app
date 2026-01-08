// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveSubscriptionModel _$ActiveSubscriptionModelFromJson(
        Map<String, dynamic> json) =>
    _ActiveSubscriptionModel(
      id: json['id'] as String,
      amount: json['amount'] as num,
      processorSubscriptionId: json['processorSubscriptionId'] as String,
      status: json['status'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      createdAt: json['createdAt'] as String,
      package: PackageModel.fromJson(json['package'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActiveSubscriptionModelToJson(
        _ActiveSubscriptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'processorSubscriptionId': instance.processorSubscriptionId,
      'status': instance.status,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'createdAt': instance.createdAt,
      'package': instance.package,
    };
