import 'package:fitness/src/features/step/domain/friends/friend_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_statistics_model.freezed.dart';
part 'user_statistics_model.g.dart';


@freezed
abstract class UserStatisticsModel with _$UserStatisticsModel {
  const factory UserStatisticsModel({
    required final int dailySteps,
    required final int yesterdaySteps,
    required final int averageStepsSevenDaysAgo,
    required final int bestDaySteps,
    required final int bestWeekSteps,
    required final int daysWon,
    required final FriendModel user,
    @Default(false) final bool winner,
  }) = _UserStatisticsModel;

  factory UserStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$UserStatisticsModelFromJson(json);

  static UserStatisticsModel initial() => UserStatisticsModel(
    dailySteps: 0,
    yesterdaySteps: 0,
    averageStepsSevenDaysAgo: 0,
    bestDaySteps: 0,
    bestWeekSteps: 0,
    daysWon: 0,
    user: FriendModel.initial(),
  );
}
