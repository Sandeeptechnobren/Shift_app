


import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/services/logger_service.dart';
import '../../domain/achievements/challenge_achievement_model.dart';
import '../../domain/challenge/challenge_model.dart';
import '../../domain/sessions/session_history_model.dart';
import '../../domain/user_challenge/user_challenge_model.dart';

abstract class ChallengeLocalDatasource{
  Future<void> persistChallenges(List<ChallengeModel> challenges);
  Future<List<ChallengeModel>> retrieveChallenges();
  Future<void> persistUserChallenge(UserChallengeModel userChallenge);
  Future<UserChallengeModel> retrieveUserChallenge();
  Future<void> persistSessionActivities(SessionHistoryModel history);
  Future<SessionHistoryModel> retrieveSessionActivities();
  Future<void> persistAchievements(ChallengeAchievementModel model);
  Future<ChallengeAchievementModel> retrieveAchievements();
}

class ChallengeLocalDatasourceImpl extends ChallengeLocalDatasource{
  ChallengeLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistChallenges(List<ChallengeModel> challenges) async{
    await localStorageService.write('challenges', ChallengeModel.encode(challenges));
    ZLoggerService.logOnInfo('PERSISTING CHALLENGES');
  }

  @override
  Future<List<ChallengeModel>> retrieveChallenges() async{
    var data = await localStorageService.read('challenges');
    ZLoggerService.logOnInfo('RETRIEVING CHALLENGES');
    return ChallengeModel.decode(data?? '');
  }

  @override
  Future<void> persistUserChallenge(UserChallengeModel userChallenge) async{
    await localStorageService.encodeAndWrite('userChallenge', userChallenge.toJson());
    ZLoggerService.logOnInfo('PERSISTING USER CHALLENGE');
  }

  @override
  Future<UserChallengeModel> retrieveUserChallenge() async{
    final data = await localStorageService.decodeAndReadMap('userChallenge');
    ZLoggerService.logOnInfo('RETRIEVING USER CHALLENGE');
    return UserChallengeModel.fromJson(data);
  }

  @override
  Future<void> persistSessionActivities(SessionHistoryModel history) async{
    await localStorageService.encodeAndWrite('sessionActivities', history.toJson());
    ZLoggerService.logOnInfo('PERSISTING SESSION ACTIVITIES');
  }

  @override
  Future<SessionHistoryModel> retrieveSessionActivities() async{
    final data = await localStorageService.decodeAndReadMap('sessionActivities');
    ZLoggerService.logOnInfo('RETRIEVING SESSION ACTIVITIES');
    return SessionHistoryModel.fromJson(data);
  }

  @override
  Future<void> persistAchievements(ChallengeAchievementModel model) async{
    await localStorageService.encodeAndWrite('achievements', model.toJson());
    ZLoggerService.logOnInfo('PERSISTING CHALLENGE ACHIEVEMENTS');
  }

  @override
  Future<ChallengeAchievementModel> retrieveAchievements() async{
    final data = await localStorageService.decodeAndReadMap('achievements');
    ZLoggerService.logOnInfo('RETRIEVING CHALLENGE ACHIEVEMENTS');
    return ChallengeAchievementModel.fromJson(data);
  }

}