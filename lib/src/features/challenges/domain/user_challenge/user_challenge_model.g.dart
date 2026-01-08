// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_challenge_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserChallengeModel _$UserChallengeModelFromJson(Map<String, dynamic> json) =>
    _UserChallengeModel(
      userChallengeId: json['userChallengeId'] as String,
      totalSteps: (json['totalSteps'] as num).toInt(),
      stepsLeft: (json['stepsLeft'] as num).toInt(),
      goal: (json['goal'] as num).toInt(),
      daysLeft: (json['daysLeft'] as num).toInt(),
      level: json['level'] as String,
      dailyCap: (json['dailyCap'] as num).toInt(),
      dailySteps: (json['dailySteps'] as num).toInt(),
      totalChallengeDays: (json['totalChallengeDays'] as num).toInt(),
    );

Map<String, dynamic> _$UserChallengeModelToJson(_UserChallengeModel instance) =>
    <String, dynamic>{
      'userChallengeId': instance.userChallengeId,
      'totalSteps': instance.totalSteps,
      'stepsLeft': instance.stepsLeft,
      'goal': instance.goal,
      'daysLeft': instance.daysLeft,
      'level': instance.level,
      'dailyCap': instance.dailyCap,
      'dailySteps': instance.dailySteps,
      'totalChallengeDays': instance.totalChallengeDays,
    };
