
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/achievements/challenge_achievement_model.dart';
import '../../domain/challenge/challenge_model.dart';
import '../../domain/participants/participant_history_model.dart';
import '../../domain/participants/participant_model.dart';
import '../../domain/sessions/session_history_model.dart';
import '../../domain/user_challenge/user_challenge_model.dart';
import '../datasources/challenge_local_datasource.dart';
import '../datasources/challenge_remote_datasource.dart';

abstract class ChallengeRepository{
  Future<Either<Failure, List<ChallengeModel>>> fetchChallenges();
  Future<Either<Failure, bool>> joinChallenge({required Map<String, dynamic> requestBody});
  Future<Either<Failure, bool>> exitChallenge({required Map<String, dynamic> requestBody});
  Future<Either<Failure, bool>> stopAndStopSession({required String userChallengeId, required Map<String, dynamic> requestBody});
  Either<Failure, Stream<ParticipantModel>> broadcastUserToParticipants();
  Either<Failure, bool> emitUserChallenge();
  Either<Failure, Stream<UserChallengeModel>> broadcastUserChallenge();
  Future<Either<Failure, ParticipantHistoryModel>> fetchLeaderboardBy({required int pageNumber, required String challengeId});
  Future<Either<Failure, SessionHistoryModel>> fetchSessionActivities({required String userChallengeId, required int pageNumber});
  Future<Either<Failure, ChallengeAchievementModel>> fetchAchievements({required String userChallengeId});
  Future<Either<Failure, SessionHistoryModel>> fetchUserSessionActivities({required String userId, required String challengeId, required int pageNumber});
  /// LOCAL DB
  Future<Either<Failure, bool>> persistChallenges(List<ChallengeModel> challenges);
  Future<Either<Failure, List<ChallengeModel>>> retrieveChallenges();
  Future<Either<Failure, bool>> persistUserChallenge(UserChallengeModel userChallenge);
  Future<Either<Failure, UserChallengeModel>> retrieveUserChallenge();
  Future<Either<Failure, bool>> persistSessionActivities(SessionHistoryModel history);
  Future<Either<Failure, SessionHistoryModel>> retrieveSessionActivities();
  Future<Either<Failure, bool>> persistAchievements(ChallengeAchievementModel model);
  Future<Either<Failure, ChallengeAchievementModel>> retrieveAchievements();
}


class ChallengeRepositoryImpl extends ChallengeRepository{
  ChallengeRepositoryImpl({
    required this.challengeLocalDatasource,
    required this.challengeRemoteDatasource,
  });

  final ChallengeLocalDatasource challengeLocalDatasource;
  final ChallengeRemoteDatasource challengeRemoteDatasource;



  @override
  Future<Either<Failure, List<ChallengeModel>>> fetchChallenges() async{
    try {
      final response = await challengeRemoteDatasource.fetchChallenges();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('challenge', 'Fetching challenges');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistChallenges(List<ChallengeModel> challenges) async{
    try {
      await challengeLocalDatasource.persistChallenges(challenges);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting challenges to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<ChallengeModel>>> retrieveChallenges() async{
    try {
      final response = await challengeLocalDatasource.retrieveChallenges();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving challenges from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> joinChallenge({required Map<String, dynamic> requestBody}) async{
    try {
      final response = await challengeRemoteDatasource.joinChallenge(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('challenge', 'Joining challenge');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> exitChallenge({required Map<String, dynamic> requestBody}) async{
    try {
      final response = await challengeRemoteDatasource.exitChallenge(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('challenge', 'Exiting challenge');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> stopAndStopSession({required String userChallengeId, required Map<String, dynamic> requestBody}) async{
    try {
      final response = await challengeRemoteDatasource.stopAndStopSession(userChallengeId: userChallengeId, requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('challenge', 'Starting and stopping sessions');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Either<Failure, Stream<ParticipantModel>> broadcastUserToParticipants() {
    try {
      final stream = challengeRemoteDatasource.broadcastUserToParticipants();
      return right(stream);
    } catch (err, st) {
      CrashService.setCrashKey('challenge', 'Broadcasting user to participants');
      return left(FailureToMessage.returnLeftError(err, st));
    }
  }

  @override
  Either<Failure, bool> emitUserChallenge() {
    try {
      challengeRemoteDatasource.emitUserChallenge();
      return right(true);
    } catch (err, st) {
      CrashService.setCrashKey('challenge', 'Broadcasting user challenge');
      return left(FailureToMessage.returnLeftError(err, st));
    }
  }

  @override
  Either<Failure, Stream<UserChallengeModel>> broadcastUserChallenge() {
    try {
      final stream = challengeRemoteDatasource.broadcastUserChallenge();
      return right(stream);
    } catch (err, st) {
      CrashService.setCrashKey('challenge', 'Broadcasting user challenge');
      return left(FailureToMessage.returnLeftError(err, st));
    }
  }

  @override
  Future<Either<Failure, ParticipantHistoryModel>> fetchLeaderboardBy({required int pageNumber, required String challengeId}) async {
    try {
      final response = await challengeRemoteDatasource.fetchLeaderboardBy(pageNumber: pageNumber, challengeId: challengeId);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('challenge', 'Fetching leaderboard');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistUserChallenge(UserChallengeModel userChallenge) async{
    try {
      await challengeLocalDatasource.persistUserChallenge(userChallenge);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting user challenge to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, UserChallengeModel>> retrieveUserChallenge() async{
    try {
      final response = await challengeLocalDatasource.retrieveUserChallenge();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving user challenge from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, SessionHistoryModel>> fetchSessionActivities({required String userChallengeId, required int pageNumber}) async{
    try {
      final response = await challengeRemoteDatasource.fetchSessionActivities(userChallengeId: userChallengeId, pageNumber: pageNumber);
      return right(response);
    } catch (e, s) {
      CrashService.setCrashKey('challenge', 'Fetching session activities');
      return left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistSessionActivities(SessionHistoryModel history) async{
    try {
      await challengeLocalDatasource.persistSessionActivities(history);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting session activities to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, SessionHistoryModel>> retrieveSessionActivities() async{
    try {
      final response = await challengeLocalDatasource.retrieveSessionActivities();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving session activities from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, ChallengeAchievementModel>> fetchAchievements({required String userChallengeId}) async{
    try {
      final response = await challengeRemoteDatasource.fetchAchievements(userChallengeId: userChallengeId);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('achievements', 'Fetching achievements');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistAchievements(ChallengeAchievementModel model) async{
    try {
      await challengeLocalDatasource.persistAchievements(model);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting challenge achievement to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, ChallengeAchievementModel>> retrieveAchievements() async{
    try {
      final response = await challengeLocalDatasource.retrieveAchievements();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving challenge achievement from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, SessionHistoryModel>> fetchUserSessionActivities({required String userId, required String challengeId, required int pageNumber}) async{
    try {
      final response = await challengeRemoteDatasource.fetchUserSessionActivities(userId: userId, challengeId: challengeId, pageNumber: pageNumber);
      return right(response);
    } catch (e, s) {
      print(e);
      print(s);
      CrashService.setCrashKey('challenge', 'Fetching participant session activities');
      return left(FailureToMessage.returnLeftError(e, s));
    }
  }

}