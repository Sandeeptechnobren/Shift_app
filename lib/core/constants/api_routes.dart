import '../services/api_config_service.dart';

class ApiRoutes {
  static final String _baseUrl = ApiConfigService.baseURL;

  /// USER
  static get signup => '$_baseUrl/api/users/register';
  static get login => '$_baseUrl/api/users/login';
  static checkUsername(String username) => '$_baseUrl/api/users/check/$username';
  static get getGenders => '$_baseUrl/api/users/get/genders';
  static get getAgeRanges => '$_baseUrl/api/users/get/age/groups';
  static get profileUpdate => '$_baseUrl/api/users/update/profile';
  static get updateProfilePhoto => '$_baseUrl/api/users/update/photo';
  static get getUserReferralLink => '$_baseUrl/api/users/generate/referral';
  static get userStepsGoal => '$_baseUrl/api/fitness/steps';
  static get updateUserGoal => '$_baseUrl/api/fitness/update/user/goal';  // Working
  static userAnalytics(String month) => '$_baseUrl/api/steps/user-analytics/$month';  // WORKING
  static compare(String friendId) => '$_baseUrl/api/steps/user-friend-statistics-comparison/$friendId';
  static get forgotPassword => '$_baseUrl/api/users/forgot-password';
  static get resetPassword => '$_baseUrl/api/user/reset-password';
  static get signUpOTP => '$_baseUrl/api/user/send-otp';

  /// REFERRALS
  static makeFriend(String referralCode) => '$_baseUrl/api/friends/add/$referralCode';
  static removeFriend(String friendId) => '$_baseUrl/api/friends/remove/$friendId';

  /// STEPS
  static get synSteps => '$_baseUrl/api/steps/store';
  static get getDailySteps => '$_baseUrl/api/steps/user-daily-steps-count';

  static get getCountries => '$_baseUrl/api/country';

  ///GROUPS
  static get createGroup => '$_baseUrl/api/groups';
  static updateGroup(String groupId) => '$_baseUrl/api/groups/$groupId';
  static deleteGroup(String groupId) => '$_baseUrl/api/groups/$groupId';
  static get leaveGroup => '$_baseUrl/api/groups/leave';
  static joinGroup(String inviteGroupCode) => '$_baseUrl/api/groups/join/$inviteGroupCode';
  static getLeaderBoardInfo(String groupId) => '$_baseUrl/api/groups/leaderboard/$groupId';
  static getGroupMembers(String groupId) => '$_baseUrl/api/groups/$groupId/members';

  static get getAllPublicGroups => '$_baseUrl/api/groups/public';
  static get getAllMyGroups => '$_baseUrl/api/groups/user';

  /// CHALLENGES
  static get fetchChallenges => '$_baseUrl/api/challenge/all';
  static get joinChallenge => '$_baseUrl/api/challenge/join';
  static fetchChallengeLeaderboard(String challengeId) => '$_baseUrl/api/challenge/leaderboard/$challengeId';
  static challengeSection(String userChallengeId) => '$_baseUrl/api/challenge/session/$userChallengeId';
  static challengeActivities(String userChallengeId) => '$_baseUrl/api/challenge/activities/$userChallengeId';
  static challengeAchievements(String userChallengeId) => '$_baseUrl/api/challenge/achievements/$userChallengeId';
  static participantChallengeSession(String userId, String challengeId) => '$_baseUrl/api/challenge/participant/$userId/activities/$challengeId';
  static get leaveChallenge => '$_baseUrl/api/challenge/leave';

  /// SUBSCRIPTIONS
  static get getSubscriptionPackages => '$_baseUrl/api/subscription/packages';  // Working with [] data
  static unSubscribe(String subscriptionId) => '$_baseUrl/api/subscription/cancel/$subscriptionId';
  // static unSubscribe(String subscriptionId) => '$_baseUrl/api/subscription/deactivate/$subscriptionId';
}
