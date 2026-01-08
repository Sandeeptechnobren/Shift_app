import 'package:freezed_annotation/freezed_annotation.dart';

import '../analytics/general_analytics_model.dart';

part 'goal_statistics_model.freezed.dart';
part 'goal_statistics_model.g.dart';


@freezed
abstract class GoalStatisticsModel with _$GoalStatisticsModel {
  const factory GoalStatisticsModel({
    required final GeneralAnalyticsModel generalAnalytics,
    required final List monthlyAnalytics,
    @Default(false) final bool loaded,
  }) = _GoalStatisticsModel;

  factory GoalStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$GoalStatisticsModelFromJson(json);


  static GoalStatisticsModel initial() => GoalStatisticsModel(
    generalAnalytics: GeneralAnalyticsModel.initial(),
    monthlyAnalytics: [],
    loaded: false
  );
}
