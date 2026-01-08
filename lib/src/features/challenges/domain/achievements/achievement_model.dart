import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_model.freezed.dart';
part 'achievement_model.g.dart';


@freezed
abstract class AchievementModel with _$AchievementModel {
  const AchievementModel._();
  const factory AchievementModel({
    required final int milestoneStep,
    required final bool achievedMilestone,
    required final bool isRewardable,
    final String? rewardImageUrl,
  }) = _AchievementModel;

  factory AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);

  static AchievementModel initial() => const AchievementModel(
    milestoneStep: 0,
    achievedMilestone: false,
    isRewardable: false,
  );

  static String encode(List<AchievementModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<AchievementModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<AchievementModel>((obj) => AchievementModel.fromJson(obj)).toList();
}



class AchievementList {
  AchievementList({required this.list});
  final List<AchievementModel> list;

  factory AchievementList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => AchievementModel.fromJson(obj) ).toList();
    return AchievementList(list: list);
  }

}
