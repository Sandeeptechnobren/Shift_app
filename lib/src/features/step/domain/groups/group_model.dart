import 'dart:convert';

import 'package:fitness/src/features/step/domain/friends/friend_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_model.freezed.dart';
part 'group_model.g.dart';

@freezed
abstract class GroupModel with _$GroupModel {
  const GroupModel._();
  const factory GroupModel({
    required final String id,
    required final String name,
    required final String? description,
    required final String imageUrl,
    @Default(false) final bool isPrivate,
    @Default(false) final bool status,
    required final String inviteLink,
    required final String inviteCode,
    @JsonKey(name: 'user') required final FriendModel creator,
  }) = _GroupModel;

  factory GroupModel.fromJson(Map<String, dynamic> json) => _$GroupModelFromJson(json);

  bool get hasThumbnail => imageUrl.isNotEmpty;
  String get visibility => isPrivate ? 'Private' : 'Public';
  String get getCreatorName => creator.username;

  static GroupModel initial() => GroupModel(id: '', name: '', description: '', imageUrl: "", inviteLink: "", inviteCode: '', creator: FriendModel.initial());

  static String encode(List<GroupModel> objects) => json.encode(
        objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
      );

  static List<GroupModel> decode(String objects) =>
      objects.isEmpty ? [] : (json.decode(objects) as List<dynamic>).map<GroupModel>((obj) => GroupModel.fromJson(obj)).toList();
}

class GroupList {
  GroupList({required this.list});
  final List<GroupModel> list;

  factory GroupList.fromJson(List<dynamic> parsedJson) {
    final list = parsedJson.map((obj) => GroupModel.fromJson(obj as Map<String, dynamic>)).toList();
    return GroupList(list: list);
  }
}
