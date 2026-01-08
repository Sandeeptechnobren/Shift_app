
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_metadata_model.freezed.dart';
part 'pagination_metadata_model.g.dart';

@freezed
abstract class PaginationMetadataModel with _$PaginationMetadataModel {
  const PaginationMetadataModel._();
  const factory PaginationMetadataModel({
    required final int totalItems,
    required final int currentPage,
    required final int totalPages,
    required final int pageSize,
  }) = _PaginationMetadataModel;

  factory PaginationMetadataModel.fromJson(Map<String, dynamic> json) => _$PaginationMetadataModelFromJson(json);


  static PaginationMetadataModel initial() => const PaginationMetadataModel(totalItems: 0, currentPage: 1, totalPages: 0, pageSize: 10);
}
