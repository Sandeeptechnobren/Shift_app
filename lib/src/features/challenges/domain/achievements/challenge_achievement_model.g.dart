// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_achievement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChallengeAchievementModel _$ChallengeAchievementModelFromJson(
        Map<String, dynamic> json) =>
    _ChallengeAchievementModel(
      totalSteps: (json['totalSteps'] as num).toInt(),
      achievements: (json['achievements'] as List<dynamic>)
          .map((e) => AchievementModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChallengeAchievementModelToJson(
        _ChallengeAchievementModel instance) =>
    <String, dynamic>{
      'totalSteps': instance.totalSteps,
      'achievements': instance.achievements,
    };
