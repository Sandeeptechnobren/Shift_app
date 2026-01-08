// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroupModel _$GroupModelFromJson(Map<String, dynamic> json) => _GroupModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String,
      isPrivate: json['isPrivate'] as bool? ?? false,
      status: json['status'] as bool? ?? false,
      inviteLink: json['inviteLink'] as String,
      inviteCode: json['inviteCode'] as String,
      creator: FriendModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GroupModelToJson(_GroupModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'isPrivate': instance.isPrivate,
      'status': instance.status,
      'inviteLink': instance.inviteLink,
      'inviteCode': instance.inviteCode,
      'user': instance.creator,
    };
