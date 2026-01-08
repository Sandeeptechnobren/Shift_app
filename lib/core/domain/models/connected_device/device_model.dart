
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';


@freezed
abstract class DeviceModel with _$DeviceModel {
  const factory DeviceModel({
    required final String name,
    required final String os,
    required final String icon,
    required final bool isConnected,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  static DeviceModel initial() => const DeviceModel(name: '', os: '', icon: '', isConnected: false);
}
