// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'age_range_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgeRangeModel _$AgeRangeModelFromJson(Map<String, dynamic> json) =>
    _AgeRangeModel(
      id: json['id'] as String,
      group: json['group'] as String,
      status: json['status'] as bool? ?? false,
    );

Map<String, dynamic> _$AgeRangeModelToJson(_AgeRangeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group': instance.group,
      'status': instance.status,
    };
