
import 'dart:async';


import '../../../../../core/constants/api_routes.dart';
import '../../../../../core/errors/error.dart';
import '../../../../../core/services/http_service_requester.dart';
import '../../../../../core/services/socket_service.dart';
import '../../domain/achievements/challenge_achievement_model.dart';
import '../../domain/challenge/challenge_model.dart';
import '../../domain/participants/participant_history_model.dart';
import '../../domain/participants/participant_model.dart';
import '../../domain/sessions/session_history_model.dart';
import '../../domain/user_challenge/user_challenge_model.dart';

abstract class ChallengeRemoteDatasource{
  Future<List<ChallengeModel>> fetchChallenges();
  Future<bool> joinChallenge({required Map<String, dynamic> requestBody});
  Future<bool> exitChallenge({required Map<String, dynamic> requestBody});
  Future<bool> stopAndStopSession({required String userChallengeId, required Map<String, dynamic> requestBody});
  Stream<ParticipantModel> broadcastUserToParticipants();
  void emitUserChallenge();
  Stream<UserChallengeModel> broadcastUserChallenge();
  Future<ParticipantHistoryModel> fetchLeaderboardBy({required int pageNumber, required String challengeId});
  Future<SessionHistoryModel> fetchSessionActivities({required String userChallengeId, required int pageNumber});
  Future<ChallengeAchievementModel> fetchAchievements({required String userChallengeId});
  Future<SessionHistoryModel> fetchUserSessionActivities({required String userId, required String challengeId, required int pageNumber});
}

class ChallengeRemoteDatasourceImpl extends ChallengeRemoteDatasource{

  ChallengeRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;



  @override
  Future<List<ChallengeModel>> fetchChallenges() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.fetchChallenges,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return ChallengeList.fromJson(body['data'] ?? []).list;
  }

  @override
  Future<bool> joinChallenge({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.joinChallenge,
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

  @override
  Future<bool> exitChallenge({required Map<String, dynamic> requestBody}) async{
    await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.leaveChallenge,
      requestBody: requestBody,
    );
    return true;
  }

  @override
  Future<bool> stopAndStopSession({required String userChallengeId, required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.challengeSection(userChallengeId),
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

  @override
  Stream<ParticipantModel> broadcastUserToParticipants() {
    StreamController<ParticipantModel> controller = StreamController<ParticipantModel>();
    SocketService().on("broadcastUserToChallengeParticipants", (data) {
      if(data != null) {
        controller.add(ParticipantModel.fromJson(data as Map<String, dynamic>));
      }
    });
    return controller.stream;
  }

  @override
  void emitUserChallenge() {
    SocketService().emit('sendUserChallenge');
  }

  @override
  Stream<UserChallengeModel> broadcastUserChallenge() {
    StreamController<UserChallengeModel> controller = StreamController<UserChallengeModel>();
    SocketService().on("broadcastUserChallenge", (data) {
      if(data != null) {
        controller.add(UserChallengeModel.fromJson(data as Map<String, dynamic>));
      }
    });
    return controller.stream;
  }

  @override
  Future<ParticipantHistoryModel> fetchLeaderboardBy({required int pageNumber, required String challengeId}) async {
    final response = await httpServiceRequester.getRequest(
        endpoint: ApiRoutes.fetchChallengeLeaderboard(challengeId),
        queryParam: {
          'page': pageNumber,
          'size': 20,
        }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return ParticipantHistoryModel.fromJson((body['data']?? {}));
  }

  @override
  Future<SessionHistoryModel> fetchSessionActivities({required String userChallengeId, required int pageNumber}) async{
    final response = await httpServiceRequester.getRequest(
        endpoint: ApiRoutes.challengeActivities(userChallengeId),
        queryParam: {
          'page': pageNumber,
          'size': 50,
        }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return SessionHistoryModel.fromJson((body['data']?? {}));
  }

  @override
  Future<ChallengeAchievementModel> fetchAchievements({required String userChallengeId}) async{
    final response = await httpServiceRequester.getRequest(
        endpoint: ApiRoutes.challengeAchievements(userChallengeId),
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }
    return ChallengeAchievementModel.fromJson(body['data']);
  }

  @override
  Future<SessionHistoryModel> fetchUserSessionActivities({required String userId, required String challengeId, required int pageNumber}) async{
    final response = await httpServiceRequester.getRequest(
        endpoint: ApiRoutes.participantChallengeSession(userId, challengeId),
        queryParam: {
          'page': pageNumber,
          'size': 10,
        }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return SessionHistoryModel.fromJson((body['data']?? {}));
  }

}