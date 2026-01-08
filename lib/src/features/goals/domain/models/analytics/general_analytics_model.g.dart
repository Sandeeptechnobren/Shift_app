// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'general_analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeneralAnalyticsModel _$GeneralAnalyticsModelFromJson(
        Map<String, dynamic> json) =>
    _GeneralAnalyticsModel(
      dailyGoal: (json['dailyGoal'] as num).toInt(),
      bestDaySteps: (json['bestDaySteps'] as num).toInt(),
      bestWeekSteps: (json['bestWeekSteps'] as num).toInt(),
    );

Map<String, dynamic> _$GeneralAnalyticsModelToJson(
        _GeneralAnalyticsModel instance) =>
    <String, dynamic>{
      'dailyGoal': instance.dailyGoal,
      'bestDaySteps': instance.bestDaySteps,
      'bestWeekSteps': instance.bestWeekSteps,
    };
