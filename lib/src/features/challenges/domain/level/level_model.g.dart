// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LevelModel _$LevelModelFromJson(Map<String, dynamic> json) => _LevelModel(
      id: json['id'] as String,
      challenge: json['challenge'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      goal: (json['goal'] as num).toInt(),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$LevelModelToJson(_LevelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'challenge': instance.challenge,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'goal': instance.goal,
      'createdAt': instance.createdAt,
    };
