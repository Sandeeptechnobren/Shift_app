// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MemberHistoryModel _$MemberHistoryModelFromJson(Map<String, dynamic> json) =>
    _MemberHistoryModel(
      members: (json['members'] as List<dynamic>)
          .map((e) => FriendModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMetadataModel.fromJson(
          json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberHistoryModelToJson(_MemberHistoryModel instance) =>
    <String, dynamic>{
      'members': instance.members,
      'meta': instance.meta,
    };
