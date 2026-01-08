import 'dart:convert';

import 'package:fitness/core/extensions/string_extension.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'package_model.freezed.dart';
part 'package_model.g.dart';


@freezed
abstract class PackageModel with _$PackageModel {
  const PackageModel._();
  const factory PackageModel({
    required final String id,
    required final String name,
    required final num amount,
    required final String duration,
    required final String imageUrl,
    required final List<String> descriptions,
    required final String status,
    required final String currentPrice,
    required final bool hasDiscount,
    required final String createdAt,
  }) = _PackageModel;

  factory PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);

  static PackageModel initial() => const PackageModel(
      id: '',
      name: '',
      amount: 0,
      duration: '',
      imageUrl: '',
      descriptions: [],
      status: '',
      currentPrice: '0',
      hasDiscount: false,
      createdAt: '',
  );

  String get getDiscountedAmount => currentPrice.toCurrencyFormat;
  String get getPackageAmount => amount.toString().toCurrencyFormat;
  // String get getDurationPrefix => duration.split('').first;
  String get getDurationPrefix {
  switch (duration.toLowerCase()) {
    case 'monthly':
      return ' per month';
    case 'weekly':
      return ' per week';
    case 'daily':
      return ' per day';
    default:
      return '';
  }
}

  static String encode(List<PackageModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<PackageModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<PackageModel>((obj) => PackageModel.fromJson(obj)).toList();
}


class PackageList {
  PackageList({required this.list});
  final List<PackageModel> list;

  factory PackageList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => PackageModel.fromJson(obj) ).toList();
    return PackageList(list: list);
  }

}