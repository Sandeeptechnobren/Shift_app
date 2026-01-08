
import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_count_model.freezed.dart';
part 'step_count_model.g.dart';


@freezed
abstract class StepCountModel with _$StepCountModel {
  const StepCountModel._();
  const factory StepCountModel({
    @Default(0) final int totalSteps,
    @Default(0) final int stepCount,
    required final DateTime date,
  }) = _StepCountModel;

  factory StepCountModel.fromJson(Map<String, dynamic> json) =>
      _$StepCountModelFromJson(json);

  static StepCountModel initial() => StepCountModel(totalSteps: 0, stepCount: 0, date: DateTime.now());

  bool get isToday{
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}
