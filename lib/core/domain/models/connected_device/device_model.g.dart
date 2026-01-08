// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => _DeviceModel(
      name: json['name'] as String,
      os: json['os'] as String,
      icon: json['icon'] as String,
      isConnected: json['isConnected'] as bool,
    );

Map<String, dynamic> _$DeviceModelToJson(_DeviceModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'os': instance.os,
      'icon': instance.icon,
      'isConnected': instance.isConnected,
    };
