import 'package:fitness/src/features/step/domain/friends/friend_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'participant_model.freezed.dart';
part 'participant_model.g.dart';


@freezed
abstract class ParticipantModel with _$ParticipantModel {
  const ParticipantModel._();
  const factory ParticipantModel({
    required final String id,
    required final FriendModel user,
    required final String challenge,
    required final String challengeLevel,
    required final String status,
    required final String updatedAt,
    // required final int totalTimeSpent,
    // required final bool sessionInProgress,
    required final int goal,
    required final int dailyStepsCap,
    required final int dailySteps,
    required final int totalSteps,
    // required final String formattedTotalTimeSpent,
  }) = _ParticipantModel;

  factory ParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ParticipantModelFromJson(json);

  static ParticipantModel initial() => ParticipantModel(
    id: '',
    user: FriendModel.initial(),
    challenge: '',
    challengeLevel: '',
    status: '',
    updatedAt: '',
    // totalTimeSpent: 0,
    // sessionInProgress: false,
    goal: 0,
    dailyStepsCap: 0,
    dailySteps: 0,
    totalSteps: 0,
    // formattedTotalTimeSpent: '',
  );

  bool get hasReachDailyStepsCap => dailySteps >= dailyStepsCap;
}
