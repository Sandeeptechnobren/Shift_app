import 'package:freezed_annotation/freezed_annotation.dart';

import 'achievement_model.dart';

part 'challenge_achievement_model.g.dart';
part 'challenge_achievement_model.freezed.dart';

@freezed
abstract class ChallengeAchievementModel with _$ChallengeAchievementModel {
  const ChallengeAchievementModel._();
  const factory ChallengeAchievementModel({
    required final int totalSteps,
    required final List<AchievementModel> achievements,
  }) = _ChallengeAchievementModel;

  factory ChallengeAchievementModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeAchievementModelFromJson(json);

  static ChallengeAchievementModel initial() => const ChallengeAchievementModel(
    totalSteps: 0,
    achievements: [],
  );
}
