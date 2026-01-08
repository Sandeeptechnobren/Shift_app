// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gender_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GenderModel _$GenderModelFromJson(Map<String, dynamic> json) => _GenderModel(
      id: json['id'] as String,
      gender: json['gender'] as String,
      status: json['status'] as bool? ?? false,
    );

Map<String, dynamic> _$GenderModelToJson(_GenderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gender': instance.gender,
      'status': instance.status,
    };
