// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParticipantHistoryModel _$ParticipantHistoryModelFromJson(
        Map<String, dynamic> json) =>
    _ParticipantHistoryModel(
      leaderBoard: (json['leaderBoard'] as List<dynamic>)
          .map((e) => ParticipantModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMetadataModel.fromJson(
          json['meta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ParticipantHistoryModelToJson(
        _ParticipantHistoryModel instance) =>
    <String, dynamic>{
      'leaderBoard': instance.leaderBoard,
      'meta': instance.meta,
    };
