// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step_count_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StepCountModel _$StepCountModelFromJson(Map<String, dynamic> json) =>
    _StepCountModel(
      totalSteps: (json['totalSteps'] as num?)?.toInt() ?? 0,
      stepCount: (json['stepCount'] as num?)?.toInt() ?? 0,
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$StepCountModelToJson(_StepCountModel instance) =>
    <String, dynamic>{
      'totalSteps': instance.totalSteps,
      'stepCount': instance.stepCount,
      'date': instance.date.toIso8601String(),
    };
