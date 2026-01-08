
import 'package:freezed_annotation/freezed_annotation.dart';

part 'general_analytics_model.freezed.dart';
part 'general_analytics_model.g.dart';


@freezed
abstract class GeneralAnalyticsModel with _$GeneralAnalyticsModel {
  const GeneralAnalyticsModel._();
  const factory GeneralAnalyticsModel({
    required final int dailyGoal,
    required final int bestDaySteps,
    required final int bestWeekSteps,
  }) = _GeneralAnalyticsModel;

  factory GeneralAnalyticsModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralAnalyticsModelFromJson(json);


  static GeneralAnalyticsModel initial() => const GeneralAnalyticsModel(
    dailyGoal: 0,
    bestDaySteps: 0,
    bestWeekSteps: 0,
  );
}
