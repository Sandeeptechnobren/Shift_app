// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comparison_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ComparisonModel _$ComparisonModelFromJson(Map<String, dynamic> json) =>
    _ComparisonModel(
      userStatistics: UserStatisticsModel.fromJson(
          json['userStatistics'] as Map<String, dynamic>),
      friendStatistics: UserStatisticsModel.fromJson(
          json['friendStatistics'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ComparisonModelToJson(_ComparisonModel instance) =>
    <String, dynamic>{
      'userStatistics': instance.userStatistics,
      'friendStatistics': instance.friendStatistics,
    };
