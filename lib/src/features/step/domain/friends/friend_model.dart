
import 'dart:convert';

import 'package:fitness/src/features/auth/domain/models/country/country_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


part 'friend_model.freezed.dart';
part 'friend_model.g.dart';

@freezed
abstract class FriendModel with _$FriendModel {
  const FriendModel._();
  const factory FriendModel({
    required final String id,
    required final String username,
    required final String email,
    required final num goal,
    final num? dailySteps,
    final String? imagePath,
    required final String updatedAt,
    @Default(false) final bool isAdmin,
    final CountryModel? country,
  }) = _FriendModel;

  factory FriendModel.fromJson(Map<String, dynamic> json) =>
      _$FriendModelFromJson(json);

  static FriendModel initial() => const FriendModel(
      id: '',
      username: '',
      email: '',
      goal: 0,
      dailySteps: 0,
      imagePath: '',
      updatedAt: '',
  );

  bool get hasProfilePhoto => (imagePath?? '').isNotEmpty;
  String get getProfilePhoto => imagePath?? '';
  bool get canSetGoal => goal == 0;
  bool get hitTodayGoal => goal != 0 && goal <= (dailySteps?? 0);
  int get getDailyStep => (dailySteps ?? 0).toInt();
  bool get hasCountry => country != null;
  String get getCountryName => country?.name ?? '';
  String get getCountryImageUrl => country?.imageUrl ?? '';

  static String encode(List<FriendModel> objects) => json.encode(
    objects.map<Map<String, dynamic>>((obj) => obj.toJson()).toList(),
  );

  static List<FriendModel> decode(String objects) => objects.isEmpty ? [] :
  (json.decode(objects) as List<dynamic>)
      .map<FriendModel>((obj) => FriendModel.fromJson(obj)).toList();

}



class FriendList {
  FriendList({required this.list});
  final List<FriendModel> list;

  factory FriendList.fromJson(List parsedJson) {
    final list = parsedJson.map((obj) => FriendModel.fromJson(obj) ).toList();
    return FriendList(list: list);
  }

}