// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionActivityModel _$SessionActivityModelFromJson(
        Map<String, dynamic> json) =>
    _SessionActivityModel(
      date: json['date'] as String,
      totalTimeSpent: json['totalTimeSpent'] as String,
      sessions: (json['sessions'] as List<dynamic>)
          .map((e) => SessionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SessionActivityModelToJson(
        _SessionActivityModel instance) =>
    <String, dynamic>{
      'date': instance.date,
      'totalTimeSpent': instance.totalTimeSpent,
      'sessions': instance.sessions,
    };
