
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_model.freezed.dart';
part 'country_model.g.dart';


@freezed
abstract class CountryModel with _$CountryModel {
  const factory CountryModel({
    required final String id,
    required final String code,
    required final String name,
    required final String imageUrl,
    required final String status,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);

  static CountryModel initial() => const CountryModel(id: '1', code: 'IND', name: 'INDIA', imageUrl: '', status: '');

  static String encode(List<CountryModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<CountryModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<CountryModel>((obj) => CountryModel.fromJson(obj)).toList();
}

class CountryList {
  CountryList({required this.list});
  final List<CountryModel> list;

  factory CountryList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => CountryModel.fromJson(obj) ).toList();
    return CountryList(list: list);
  }

}