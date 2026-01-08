// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParticipantModel _$ParticipantModelFromJson(Map<String, dynamic> json) =>
    _ParticipantModel(
      id: json['id'] as String,
      user: FriendModel.fromJson(json['user'] as Map<String, dynamic>),
      challenge: json['challenge'] as String,
      challengeLevel: json['challengeLevel'] as String,
      status: json['status'] as String,
      updatedAt: json['updatedAt'] as String,
      goal: (json['goal'] as num).toInt(),
      dailyStepsCap: (json['dailyStepsCap'] as num).toInt(),
      dailySteps: (json['dailySteps'] as num).toInt(),
      totalSteps: (json['totalSteps'] as num).toInt(),
    );

Map<String, dynamic> _$ParticipantModelToJson(_ParticipantModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'challenge': instance.challenge,
      'challengeLevel': instance.challengeLevel,
      'status': instance.status,
      'updatedAt': instance.updatedAt,
      'goal': instance.goal,
      'dailyStepsCap': instance.dailyStepsCap,
      'dailySteps': instance.dailySteps,
      'totalSteps': instance.totalSteps,
    };
