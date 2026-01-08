import 'package:freezed_annotation/freezed_annotation.dart';

import '../sessions/session_model.dart';

part 'user_challenge_model.g.dart';
part 'user_challenge_model.freezed.dart';

@freezed
abstract class UserChallengeModel with _$UserChallengeModel {
  const factory UserChallengeModel({
    required final String userChallengeId,
    required final int totalSteps,
    required final int stepsLeft,
    required final int goal,
    required final int daysLeft,
    required final String level,
    required final int dailyCap,
    required final int dailySteps,
    required final int totalChallengeDays,
    // required final bool sessionInProgress,
    // required final List<SessionModel> challengeSessions,
  }) = _UserChallengeModel;

  factory UserChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeModelFromJson(json);

  static UserChallengeModel initial() => const UserChallengeModel(
    userChallengeId: '',
    totalSteps: 0,
    stepsLeft: 0,
    goal: 0,
    daysLeft: 0,
    level: '',
    dailyCap: 0,
    dailySteps: 0,
    totalChallengeDays: 0,
    // sessionInProgress: false,
    // challengeSessions: [],
  );
}
