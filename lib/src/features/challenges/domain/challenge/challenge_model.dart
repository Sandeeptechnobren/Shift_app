
import 'dart:convert';

import 'package:fitness/src/features/challenges/domain/level/level_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_model.g.dart';
part 'challenge_model.freezed.dart';

@freezed
abstract class ChallengeModel with _$ChallengeModel {
  const ChallengeModel._();
  const factory ChallengeModel({
    required final String id,
    required final String title,
    required final String description,
    required final String imageUrl,
    required final String startDate,
    required final String endDate,
    required final String createdAt,
    required final bool locked,
    required final List<LevelModel> levels,
}) = _ChallengeModel;

  factory ChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeModelFromJson(json);

  static ChallengeModel initial() => const ChallengeModel(
    id: '',
    title: '',
    description: '',
    imageUrl: '',
    startDate: '',
    endDate: '',
    createdAt: '',
    locked: true,
    levels: [],
  );

  static String encode(List<ChallengeModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<ChallengeModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<ChallengeModel>((obj) => ChallengeModel.fromJson(obj)).toList();
}



class ChallengeList {
  ChallengeList({required this.list});
  final List<ChallengeModel> list;

  factory ChallengeList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => ChallengeModel.fromJson(obj) ).toList();
    return ChallengeList(list: list);
  }

}
