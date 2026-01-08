// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AchievementModel _$AchievementModelFromJson(Map<String, dynamic> json) =>
    _AchievementModel(
      milestoneStep: (json['milestoneStep'] as num).toInt(),
      achievedMilestone: json['achievedMilestone'] as bool,
      isRewardable: json['isRewardable'] as bool,
      rewardImageUrl: json['rewardImageUrl'] as String?,
    );

Map<String, dynamic> _$AchievementModelToJson(_AchievementModel instance) =>
    <String, dynamic>{
      'milestoneStep': instance.milestoneStep,
      'achievedMilestone': instance.achievedMilestone,
      'isRewardable': instance.isRewardable,
      'rewardImageUrl': instance.rewardImageUrl,
    };
