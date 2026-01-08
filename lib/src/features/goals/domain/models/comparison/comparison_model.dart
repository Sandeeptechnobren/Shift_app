import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_statistics_model.dart';

part 'comparison_model.freezed.dart';
part 'comparison_model.g.dart';


@freezed
abstract class ComparisonModel with _$ComparisonModel {
  const factory ComparisonModel({
    required final UserStatisticsModel userStatistics,
    required final UserStatisticsModel friendStatistics,
  }) = _ComparisonModel;

  factory ComparisonModel.fromJson(Map<String, dynamic> json) =>
      _$ComparisonModelFromJson(json);

  static ComparisonModel initial() => ComparisonModel(
    userStatistics: UserStatisticsModel.initial(),
    friendStatistics: UserStatisticsModel.initial(),
  );

}
