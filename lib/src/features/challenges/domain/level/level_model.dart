
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'level_model.freezed.dart';
part 'level_model.g.dart';


@freezed
abstract class LevelModel with _$LevelModel {
  const LevelModel._();
  const factory LevelModel({
    required final String id,
    required final String challenge,
    required final String title,
    required final String description,
    required final String imageUrl,
    required final int goal,
    required final String createdAt,
  }) = _LevelModel;

  factory LevelModel.fromJson(Map<String, dynamic> json) =>
      _$LevelModelFromJson(json);

  static LevelModel initial() => const LevelModel(
      id: '',
      challenge: '',
      title: '',
      description: '',
      imageUrl: '',
      goal: 0,
      createdAt: '',
  );

  static String encode(List<LevelModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<LevelModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<LevelModel>((obj) => LevelModel.fromJson(obj)).toList();
}



class LevelList {
  LevelList({required this.list});
  final List<LevelModel> list;

  factory LevelList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => LevelModel.fromJson(obj) ).toList();
    return LevelList(list: list);
  }

}
