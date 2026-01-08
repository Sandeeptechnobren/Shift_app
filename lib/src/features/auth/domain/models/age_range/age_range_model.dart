
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'age_range_model.freezed.dart';
part 'age_range_model.g.dart';


@freezed
abstract class AgeRangeModel with _$AgeRangeModel {
  const factory AgeRangeModel({
    required final String id,
    required final String group,
    @Default(false) final bool status,
  }) = _AgeRangeModel;

  factory AgeRangeModel.fromJson(Map<String, dynamic> json) =>
      _$AgeRangeModelFromJson(json);

  static AgeRangeModel initial() => const AgeRangeModel(id: '', group: '');

  static String encode(List<AgeRangeModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<AgeRangeModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<AgeRangeModel>((obj) => AgeRangeModel.fromJson(obj)).toList();
}

class AgeRangeList {
  AgeRangeList({required this.list});
  final List<AgeRangeModel> list;

  factory AgeRangeList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => AgeRangeModel.fromJson(obj) ).toList();
    return AgeRangeList(list: list);
  }

}