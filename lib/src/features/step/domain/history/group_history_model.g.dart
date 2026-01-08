// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroupHistoryModel _$GroupHistoryModelFromJson(Map<String, dynamic> json) =>
    _GroupHistoryModel(
      groups: (json['groups'] as List<dynamic>)
          .map((e) => GroupModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: PaginationMetadataModel.fromJson(
          json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GroupHistoryModelToJson(_GroupHistoryModel instance) =>
    <String, dynamic>{
      'groups': instance.groups,
      'metadata': instance.metadata,
    };
