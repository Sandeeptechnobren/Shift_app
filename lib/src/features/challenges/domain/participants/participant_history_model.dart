import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/domain/models/metadata/pagination_metadata_model.dart';
import 'participant_model.dart';

part 'participant_history_model.freezed.dart';
part 'participant_history_model.g.dart';

@freezed
abstract class ParticipantHistoryModel with _$ParticipantHistoryModel {
  const factory ParticipantHistoryModel({
    required final List<ParticipantModel> leaderBoard,
    required final PaginationMetadataModel meta,
  }) = _ParticipantHistoryModel;

  factory ParticipantHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$ParticipantHistoryModelFromJson(json);

  static ParticipantHistoryModel initial() => ParticipantHistoryModel(
    leaderBoard: [],
    meta: PaginationMetadataModel.initial(),
  );
}
