
import 'package:fitness/core/domain/models/metadata/pagination_metadata_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../friends/friend_model.dart';

part 'member_history_model.freezed.dart';
part 'member_history_model.g.dart';

@freezed
abstract class MemberHistoryModel with _$MemberHistoryModel {
  const MemberHistoryModel._();
  const factory MemberHistoryModel({
    required final List<FriendModel> members,
    required final PaginationMetadataModel meta,
  }) = _MemberHistoryModel;

  factory MemberHistoryModel.fromJson(Map<String, dynamic> json) => _$MemberHistoryModelFromJson(json);


  static MemberHistoryModel initial() => MemberHistoryModel(members: [], meta: PaginationMetadataModel.initial());
}
