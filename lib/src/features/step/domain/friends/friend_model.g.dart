// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FriendModel _$FriendModelFromJson(Map<String, dynamic> json) => _FriendModel(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      goal: json['goal'] as num,
      dailySteps: json['dailySteps'] as num?,
      imagePath: json['imagePath'] as String?,
      updatedAt: json['updatedAt'] as String,
      isAdmin: json['isAdmin'] as bool? ?? false,
      country: json['country'] == null
          ? null
          : CountryModel.fromJson(json['country'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FriendModelToJson(_FriendModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'goal': instance.goal,
      'dailySteps': instance.dailySteps,
      'imagePath': instance.imagePath,
      'updatedAt': instance.updatedAt,
      'isAdmin': instance.isAdmin,
      'country': instance.country,
    };
