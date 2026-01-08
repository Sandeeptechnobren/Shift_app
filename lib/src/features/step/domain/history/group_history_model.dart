
import 'package:fitness/core/domain/models/metadata/pagination_metadata_model.dart';
import 'package:fitness/src/features/step/domain/groups/group_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_history_model.freezed.dart';
part 'group_history_model.g.dart';

@freezed
abstract class GroupHistoryModel with _$GroupHistoryModel {
  const GroupHistoryModel._();
  const factory GroupHistoryModel({
    required final List<GroupModel> groups,
    required final PaginationMetadataModel metadata,
  }) = _GroupHistoryModel;

  factory GroupHistoryModel.fromJson(Map<String, dynamic> json) => _$GroupHistoryModelFromJson(json);


  static GroupHistoryModel initial() => GroupHistoryModel(groups: [], metadata: PaginationMetadataModel.initial());
}
