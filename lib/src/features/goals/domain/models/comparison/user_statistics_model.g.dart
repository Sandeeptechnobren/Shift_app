// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserStatisticsModel _$UserStatisticsModelFromJson(Map<String, dynamic> json) =>
    _UserStatisticsModel(
      dailySteps: (json['dailySteps'] as num).toInt(),
      yesterdaySteps: (json['yesterdaySteps'] as num).toInt(),
      averageStepsSevenDaysAgo:
          (json['averageStepsSevenDaysAgo'] as num).toInt(),
      bestDaySteps: (json['bestDaySteps'] as num).toInt(),
      bestWeekSteps: (json['bestWeekSteps'] as num).toInt(),
      daysWon: (json['daysWon'] as num).toInt(),
      user: FriendModel.fromJson(json['user'] as Map<String, dynamic>),
      winner: json['winner'] as bool? ?? false,
    );

Map<String, dynamic> _$UserStatisticsModelToJson(
        _UserStatisticsModel instance) =>
    <String, dynamic>{
      'dailySteps': instance.dailySteps,
      'yesterdaySteps': instance.yesterdaySteps,
      'averageStepsSevenDaysAgo': instance.averageStepsSevenDaysAgo,
      'bestDaySteps': instance.bestDaySteps,
      'bestWeekSteps': instance.bestWeekSteps,
      'daysWon': instance.daysWon,
      'user': instance.user,
      'winner': instance.winner,
    };
