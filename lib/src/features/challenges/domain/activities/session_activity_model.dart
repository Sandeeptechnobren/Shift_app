import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../sessions/session_model.dart';

part 'session_activity_model.freezed.dart';
part 'session_activity_model.g.dart';


@freezed
abstract class SessionActivityModel with _$SessionActivityModel {
  const factory SessionActivityModel({
    required final String date,
    required final String totalTimeSpent,
    required final List<SessionModel> sessions,
  }) = _SessionActivityModel;

  factory SessionActivityModel.fromJson(Map<String, dynamic> json) =>
      _$SessionActivityModelFromJson(json);

  static SessionActivityModel initial() => const SessionActivityModel(
    date: '',
    totalTimeSpent: '',
    sessions: [],
  );

  static String encode(List<SessionActivityModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<SessionActivityModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<SessionActivityModel>((obj) => SessionActivityModel.fromJson(obj)).toList();
}


class SessionActivityList {
  SessionActivityList({required this.list});
  final List<SessionActivityModel> list;

  factory SessionActivityList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => SessionActivityModel.fromJson(obj) ).toList();
    return SessionActivityList(list: list);
  }

}
