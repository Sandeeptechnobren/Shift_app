import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_model.freezed.dart';
part 'session_model.g.dart';


@freezed
abstract class SessionModel with _$SessionModel {
  const SessionModel._();
  const factory SessionModel({
    // required final String id,
    // required final String userChallenge,
    // required final bool inProgress,
    // required final String startDateAndTime,
    // required final String endDateAndTime,
    // required final int timeSpent,
    // required final int startSteps,
    // required final int endSteps,
    required final int steps,
    // required final String formattedTimeSpent,
    required final String date,
  }) = _SessionModel;

  factory SessionModel.fromJson(Map<String, dynamic> json) =>
      _$SessionModelFromJson(json);

  static SessionModel initial() => const SessionModel(
    // id: '',
    // userChallenge: '',
    // inProgress: false,
    // startDateAndTime: '',
    // endDateAndTime: '',
    // timeSpent: 0,
    // startSteps: 0,
    // endSteps: 0,
    steps: 0,
    // formattedTimeSpent: '',
    date: ''
  );


  static String encode(List<SessionModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<SessionModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<SessionModel>((obj) => SessionModel.fromJson(obj)).toList();
}


class SessionList {
  SessionList({required this.list});
  final List<SessionModel> list;

  factory SessionList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => SessionModel.fromJson(obj) ).toList();
    return SessionList(list: list);
  }

}
