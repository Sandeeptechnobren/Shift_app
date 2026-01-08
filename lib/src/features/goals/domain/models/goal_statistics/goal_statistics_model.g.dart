// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GoalStatisticsModel _$GoalStatisticsModelFromJson(Map<String, dynamic> json) =>
    _GoalStatisticsModel(
      generalAnalytics: GeneralAnalyticsModel.fromJson(
          json['generalAnalytics'] as Map<String, dynamic>),
      monthlyAnalytics: json['monthlyAnalytics'] as List<dynamic>,
      loaded: json['loaded'] as bool? ?? false,
    );

Map<String, dynamic> _$GoalStatisticsModelToJson(
        _GoalStatisticsModel instance) =>
    <String, dynamic>{
      'generalAnalytics': instance.generalAnalytics,
      'monthlyAnalytics': instance.monthlyAnalytics,
      'loaded': instance.loaded,
    };
