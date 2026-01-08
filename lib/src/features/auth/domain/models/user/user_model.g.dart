// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
      id: json['id'] as String,
      username: json['username'] as String,
      firstname: json['firstname'] as String?,
      lastname: json['lastname'] as String?,
      email: json['email'] as String,
      gender: GenderModel.fromJson(json['gender'] as Map<String, dynamic>),
      ageGroup:
          AgeRangeModel.fromJson(json['ageGroup'] as Map<String, dynamic>),
      goal: json['goal'] as num,
      dailySteps: json['dailySteps'] as num?,
      imagePath: json['imagePath'] as String?,
      referralUrl: json['referralUrl'] as String?,
      country: json['country'] == null
          ? null
          : CountryModel.fromJson(json['country'] as Map<String, dynamic>),
      hasJoinedChallenge: json['hasJoinedChallenge'] as bool?,
      activeSubscriptions: (json['activeSubscriptions'] as List<dynamic>?)
          ?.map((e) =>
              ActiveSubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'firstname': instance.firstname,
      'lastname': instance.lastname,
      'email': instance.email,
      'gender': instance.gender,
      'ageGroup': instance.ageGroup,
      'goal': instance.goal,
      'dailySteps': instance.dailySteps,
      'imagePath': instance.imagePath,
      'referralUrl': instance.referralUrl,
      'country': instance.country,
      'hasJoinedChallenge': instance.hasJoinedChallenge,
      'activeSubscriptions': instance.activeSubscriptions,
    };
