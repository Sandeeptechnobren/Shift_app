import 'package:freezed_annotation/freezed_annotation.dart';

import '../packages/package_model.dart';

part 'active_subscription_model.g.dart';
part 'active_subscription_model.freezed.dart';

@freezed
abstract class ActiveSubscriptionModel with _$ActiveSubscriptionModel {
  const factory ActiveSubscriptionModel({
    required final String id,
    required final num amount,
    required final String processorSubscriptionId,
    required final String status,
    required final String startDate,
    required final String endDate,
    required final String createdAt,
    required final PackageModel package,
  }) = _ActiveSubscriptionModel;

  factory ActiveSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveSubscriptionModelFromJson(json);

  static ActiveSubscriptionModel initial() => ActiveSubscriptionModel(
      id: '',
      amount: 0,
      processorSubscriptionId: '',
      status: '',
      startDate: '',
      endDate: '',
      createdAt: '',
      package: PackageModel.initial(),
  );
}
