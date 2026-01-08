// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionHistoryModelModel _$SessionHistoryModelModelFromJson(
        Map<String, dynamic> json) =>
    _SessionHistoryModelModel(
      sessions: (json['sessions'] as List<dynamic>)
          .map((e) => SessionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMetadataModel.fromJson(
          json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SessionHistoryModelModelToJson(
        _SessionHistoryModelModel instance) =>
    <String, dynamic>{
      'sessions': instance.sessions,
      'meta': instance.meta,
    };
