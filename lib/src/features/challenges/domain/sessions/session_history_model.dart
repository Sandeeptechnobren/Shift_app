import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/domain/models/metadata/pagination_metadata_model.dart';
import 'session_model.dart';

part 'session_history_model.freezed.dart';
part 'session_history_model.g.dart';

@freezed
abstract class SessionHistoryModel with _$SessionHistoryModel {
  const factory SessionHistoryModel({
    required final List<SessionModel> sessions,
    required final PaginationMetadataModel meta,
  }) = _SessionHistoryModelModel;

  factory SessionHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$SessionHistoryModelFromJson(json);

  static SessionHistoryModel initial() => SessionHistoryModel(
    sessions: [],
    meta: PaginationMetadataModel.initial(),
  );
}
