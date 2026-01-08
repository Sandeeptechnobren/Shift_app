
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'gender_model.freezed.dart';
part 'gender_model.g.dart';


@freezed
abstract class GenderModel with _$GenderModel {
  const factory GenderModel({
    required final String id,
    required final String gender,
    @Default(false) final bool status,
  }) = _GenderModel;

  factory GenderModel.fromJson(Map<String, dynamic> json) =>
      _$GenderModelFromJson(json);

  static GenderModel initial() => const GenderModel(id: '1', gender: 'Female');

  static String encode(List<GenderModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<GenderModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<GenderModel>((obj) => GenderModel.fromJson(obj)).toList();
}

class GenderList {
  GenderList({required this.list});
  final List<GenderModel> list;

  factory GenderList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => GenderModel.fromJson(obj) ).toList();
    return GenderList(list: list);
  }

}