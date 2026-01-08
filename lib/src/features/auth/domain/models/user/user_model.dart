
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../space/domain/subscriptions/active_subscription_model.dart';
import '../age_range/age_range_model.dart';
import '../country/country_model.dart';
import '../gender/gender_model.dart';


part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();
  const factory UserModel({
    required final String id,
    required final String username,
    final String? firstname,
    final String? lastname,
    required final String email,
    required final GenderModel gender,
    required final AgeRangeModel ageGroup,
    required final num goal,
    final num? dailySteps,
    final String? imagePath,
    final String? referralUrl,
    final CountryModel? country,
    final bool? hasJoinedChallenge,
    final List<ActiveSubscriptionModel>? activeSubscriptions,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  static UserModel initial() => UserModel(
      id: '',
      username: 'KB',
      firstname: 'Krishna',
      lastname: 'Raj',
      email: 'krishnarajviroja@gmail.com',
      gender: GenderModel.initial(),
      ageGroup: AgeRangeModel.initial(),
      goal: 1000,
      dailySteps: 0,
      imagePath: '',
      referralUrl: '',
      country: CountryModel.initial(),
      activeSubscriptions: [],
  );

  bool get hasProfilePhoto => (imagePath?? '').isNotEmpty;
  bool get canSetGoal => goal == 0;
  bool get hitTodayGoal => goal != 0 && goal <= (dailySteps?? 0);
  int get getDailyStep => (dailySteps ?? 0).toInt();
  String get getReferralUrl => referralUrl?? '';
  String get getCountryName => country?.name ?? '';
  String get getCountryImageUrl => country?.imageUrl ?? '';
  bool get hasCountry => country != null;
  bool get joinedChallenge => hasJoinedChallenge ?? false;
  List<ActiveSubscriptionModel> get getActiveSubscription => (activeSubscriptions?? []);
  bool get hasActiveSubscription => (activeSubscriptions?? []).isNotEmpty;
  bool hasSubscriptionBy(String packageId) => (activeSubscriptions?? []).any((subscription) => subscription.package.id == packageId);
  ActiveSubscriptionModel getSubscriptionBy(String packageId) => (activeSubscriptions?? []).firstWhere((subscription) => subscription.package.id == packageId, orElse: () => ActiveSubscriptionModel.initial());

}