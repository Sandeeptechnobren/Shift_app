// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_metadata_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaginationMetadataModel _$PaginationMetadataModelFromJson(
        Map<String, dynamic> json) =>
    _PaginationMetadataModel(
      totalItems: (json['totalItems'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
    );

Map<String, dynamic> _$PaginationMetadataModelToJson(
        _PaginationMetadataModel instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'pageSize': instance.pageSize,
    };
