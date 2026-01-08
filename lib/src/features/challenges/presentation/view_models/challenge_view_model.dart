

import 'dart:async';
import 'dart:collection';

import 'package:fitness/core/services/logger_service.dart';
import 'package:fitness/core/view_models/base_view_model.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/challenges/domain/achievements/achievement_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../../core/domain/models/metadata/pagination_metadata_model.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../shared_widgets/modals/error_modal_content.dart';
import '../../data/repositories/challenge_repository.dart';
import '../../domain/achievements/challenge_achievement_model.dart';
import '../../domain/challenge/challenge_model.dart';
import '../../domain/participants/participant_history_model.dart';
import '../../domain/participants/participant_model.dart';
import '../../domain/sessions/session_history_model.dart';
import '../../domain/sessions/session_model.dart';
import '../../domain/user_challenge/user_challenge_model.dart';

class ChallengeViewModel extends BaseViewModel{
  final _challengeRepository = sl.get<ChallengeRepository>();

  List<ChallengeModel> _challenges = [];
  bool _participate = false;
  String _selectedLevel = '';
  StreamSubscription<ParticipantModel>? _participantSubscription;
  StreamSubscription<UserChallengeModel>? _userChallengeSubscription;
  ParticipantHistoryModel _leaderboardHistory = ParticipantHistoryModel.initial();
  UserChallengeModel _userChallenge = UserChallengeModel.initial();
  SessionHistoryModel _sessionHistory = SessionHistoryModel.initial();
  SessionHistoryModel _userSessionHistory = SessionHistoryModel.initial();
  ChallengeAchievementModel _challengeAchievement = ChallengeAchievementModel.initial();

  String get getSelectedLevel => _selectedLevel;

  set setSelectedLevel(String id){
    _selectedLevel = id;
    notifyListeners();
  }

  set setParticipate(bool value){
    _participate = value;
    notifyListeners();
  }

  bool get hasParticipated => _participate;

  set setChallenges(List<ChallengeModel> data){
    _challenges = data;
    _persistChallenges();
  }

  UnmodifiableListView<ChallengeModel> get getChallenges => UnmodifiableListView(_challenges);

  Future<void> fetchChallenges() async {
    setError = null;
    setLoading(true, component: 'challenges');

    final result = await _challengeRepository.fetchChallenges();
    result.fold((failure) {
      setComponentErrorType = {
        'component': 'challenges',
        'error': FailureToMessage.mapFailureToMessage(failure),
      };
      setLoading(false, component: 'challenges');
    }, (list) {
      setChallenges = list;
      setLoading(false, component: 'challenges');
    });
  }

  Future<void> joinChallenge(BuildContext context, {required Map<String, dynamic> requestBody}) async {
    AppDialog.loadingDialog(context);

    final result = await _challengeRepository.joinChallenge(requestBody: requestBody);
    if (context.mounted) {
      AppNavigator.pop(context);
    }

    result.fold((failure) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(failure),
          ),
        );
      });
    }, (data) {
      final userProvider = context.read<UserViewModel>();
      userProvider.setUser = userProvider.getUser.copyWith(
        hasJoinedChallenge: true,
      );
    });
  }

  Future<void> exitChallenge(BuildContext context, {required Map<String, dynamic> requestBody}) async {
    AppDialog.loadingDialog(context);

    final result = await _challengeRepository.exitChallenge(requestBody: requestBody);
    if (context.mounted) {
      AppNavigator.pop(context);
    }

    result.fold((failure) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(failure),
          ),
        );
      });
    }, (data) {
      final userProvider = context.read<UserViewModel>();
      userProvider.setUser = userProvider.getUser.copyWith(
        hasJoinedChallenge: false
      );
      setParticipate = false;
      setSelectedLevel = '';
    });
  }

  Future<void> stopAndStopSession(BuildContext context, {bool navigate = false, required String userChallengeId, required Map<String, dynamic> requestBody}) async {
    AppDialog.loadingDialog(context);

    final result = await _challengeRepository.stopAndStopSession(userChallengeId: userChallengeId, requestBody: requestBody);
    if (context.mounted) {
      AppNavigator.pop(context);
    }

    result.fold((failure) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(failure),
          ),
        );
      });
    }, (data) {
      _userChallenge = _userChallenge.copyWith(
        // sessionInProgress: requestBody['sessionInProgress']
      );
      notifyListeners();

      if(navigate){
        AppNavigator.pushNamed(context, AppRoute.challengeTimerScreen);
      }
    });
  }

  void broadcastUserToParticipants() {
    final result = _challengeRepository.broadcastUserToParticipants();
    result.fold((l) => null, (stream) {
      if (_participantSubscription != null) {
        _participantSubscription?.cancel();
      }
      _participantSubscription = stream.listen((streamData) {
        final foundIndex = _leaderboardHistory.leaderBoard.indexWhere((participant) => participant.id == streamData.id);
        if (foundIndex > -1) {
          List<ParticipantModel> participants = List.from(_leaderboardHistory.leaderBoard);
          participants[foundIndex] = streamData;
          setLeaderboard = _leaderboardHistory.copyWith(
            leaderBoard: participants,
            // _sortParticipants(participants),
          );
        }

        ZLoggerService.logOnInfo('BROADCASTING PARTICIPANT $streamData');
      });
    });
  }

  void emitUserChallenge() {
    final result = _challengeRepository.emitUserChallenge();
    result.fold((l) => null, (r) => ZLoggerService.logOnInfo('EMITTED USER CHALLENGES'));
  }

  UserChallengeModel get getUserChallenge => _userChallenge;

  void broadcastUserChallenge() {
    final result = _challengeRepository.broadcastUserChallenge();
    result.fold((l) => null, (stream) {
      if (_userChallengeSubscription != null) {
        _userChallengeSubscription?.cancel();
      }
      _userChallengeSubscription = stream.listen((streamData) {
        _userChallenge = streamData;
        notifyListeners();
        _persistUserChallenge();
      });
    });
  }

  /// LEADERBOARD
  set setLeaderboard(ParticipantHistoryModel history) {
    final participantsSet = history.leaderBoard.toSet().toList();
    final mhistory = history.copyWith(
      leaderBoard: participantsSet
    );
    _leaderboardHistory = mhistory;
    notifyListeners();
  }

  UnmodifiableListView<ParticipantModel> get getLeaderBoardParticipants => UnmodifiableListView(_leaderboardHistory.leaderBoard);
  PaginationMetadataModel get getLeaderboardMeta => _leaderboardHistory.meta;
  bool get isLeaderboardParticipantsFinish => (_leaderboardHistory.meta.currentPage == _leaderboardHistory.meta.totalPages || _leaderboardHistory.meta.totalPages == 0);

  Future<void> fetchLeaderboard({required String challengeId, int pageNumber = 1}) async {
    // if(pageNumber == 1){
    //   _leaderboardHistory = _leaderboardHistory.copyWith(
    //     leaderBoard: [],
    //     meta: PaginationMetadataModel.initial(),
    //   );
    // }
    setLoading(true, component: 'leaderboard');
    final result = await _challengeRepository.fetchLeaderboardBy(pageNumber: pageNumber, challengeId: challengeId);

    result.fold((left) {
      AppDialog.showWarningAlert(AppNavigator.navigatorContext, FailureToMessage.mapFailureToMessage(left),);
      setLoading(false, component: 'leaderboard');
    }, (history) async {

      setLoading(false, component: 'leaderboard', notify: false);

      if (pageNumber > 1) {
        List<ParticipantModel> participants = List.from(_leaderboardHistory.leaderBoard)..addAll(history.leaderBoard);
        setLeaderboard = _leaderboardHistory.copyWith(
          leaderBoard: participants,
          // _sortParticipants(participants),
          meta: history.meta,
        );
      } else {
        setLeaderboard = _leaderboardHistory.copyWith(
          leaderBoard: List.from(history.leaderBoard),
          // _sortParticipants(List.from(history.leaderBoard)),
          meta: history.meta,
        );
      }
    });
  }

  // List<ParticipantModel> _sortParticipants(List<ParticipantModel> participants) {
  //   participants.sort((pickedParticipant, nextParticipant) => nextParticipant.totalSteps.compareTo(pickedParticipant.totalSteps));
  //   return participants;
  // }

  /// ACHIEVEMENTS
  int get getAchievementTotalSteps =>_challengeAchievement.totalSteps;
  UnmodifiableListView<AchievementModel> get getAchievements => UnmodifiableListView(_challengeAchievement.achievements);
  bool get hasAchieveTarget {
    final achievement = _challengeAchievement.achievements.lastWhere((achievement) => achievement.achievedMilestone, orElse: () => AchievementModel.initial());
    return achievement != AchievementModel.initial();
  }
  AchievementModel get achievedTargetAchievement {
    final achievement = _challengeAchievement.achievements.lastWhere((achievement) => achievement.achievedMilestone, orElse: () => AchievementModel.initial());
    return achievement;
  }
  set setChallengeAchievement(ChallengeAchievementModel data){
    _challengeAchievement = data;
    notifyListeners();
    _persistAchievements();
  }

  Future<void> fetchAchievements(String userChallengeId) async {
    setError = null;
    setLoading(true, component: 'achievements');
    final result = await _challengeRepository.fetchAchievements(userChallengeId: userChallengeId);

    result.fold((left) {
      setComponentErrorType = {
        'component': 'achievements',
        'error': FailureToMessage.mapFailureToMessage(left),
      };
      setLoading(false, component: 'achievements');
    }, (achievements) async {

      setLoading(false, component: 'achievements', notify: false);
      setChallengeAchievement = achievements;
    });
  }


  ///ACTIVITIES
  UnmodifiableListView<SessionModel> get getSessionActivities => UnmodifiableListView(_sessionHistory.sessions);
  PaginationMetadataModel get getSessionActivitiesMeta => _sessionHistory.meta;
  bool get isSessionActivitiesFinish => (_sessionHistory.meta.currentPage == _sessionHistory.meta.totalPages || _sessionHistory.meta.totalPages == 0);

  set setSessionActivities(SessionHistoryModel data){
    _sessionHistory = data;
    notifyListeners();
  }

  Future<void> fetchSessionActivities(String userChallengeId, {int pageNumber = 1}) async {
    setError = null;
    setLoading(true, component: 'sessionActivities');
    final result = await _challengeRepository.fetchSessionActivities(userChallengeId: userChallengeId, pageNumber: pageNumber);

    result.fold((left) {
      setComponentErrorType = {
        'component': 'sessionActivities',
        'error': FailureToMessage.mapFailureToMessage(left),
      };
      setLoading(false, component: 'sessionActivities');
    }, (history) async {

      setLoading(false, component: 'sessionActivities', notify: false);

      if (pageNumber > 1) {
        List<SessionModel> activities = List.from(_sessionHistory.sessions)..addAll(history.sessions);
        setSessionActivities = _sessionHistory.copyWith(
          sessions: activities,
          meta: history.meta,
        );
      } else {
        setSessionActivities = _sessionHistory.copyWith(
          sessions: List.from(history.sessions),
          meta: history.meta,
        );
        _persistSessionActivities();
      }
    });
  }


  ///USER SESSION ACTIVITIES
  UnmodifiableListView<SessionModel> get getUserSessionActivities => UnmodifiableListView(_userSessionHistory.sessions);
  PaginationMetadataModel get getUserSessionActivitiesMeta => _userSessionHistory.meta;
  bool get isUserSessionActivitiesFinish => (_userSessionHistory.meta.currentPage == _userSessionHistory.meta.totalPages || _userSessionHistory.meta.totalPages == 0);

  set setUserSessionActivities(SessionHistoryModel data){
    _userSessionHistory = data;
    notifyListeners();
  }

  Future<void> fetchUserSessionActivities(String userId, String challengeId, {int pageNumber = 1}) async {
    setError = null;
    setLoading(true, component: 'userSessionActivities');
    final result = await _challengeRepository.fetchUserSessionActivities(userId: userId, challengeId: challengeId, pageNumber: pageNumber);

    result.fold((left) {
      setComponentErrorType = {
        'component': 'userSessionActivities',
        'error': FailureToMessage.mapFailureToMessage(left),
      };
      setLoading(false, component: 'userSessionActivities');
    }, (history) async {

      setLoading(false, component: 'userSessionActivities', notify: false);

      if (pageNumber > 1) {
        List<SessionModel> activities = List.from(_userSessionHistory.sessions)..addAll(history.sessions);
        setUserSessionActivities = _userSessionHistory.copyWith(
          sessions: activities,
          meta: history.meta,
        );
      } else {
        setUserSessionActivities = _userSessionHistory.copyWith(
          sessions: List.from(history.sessions),
          meta: history.meta,
        );
      }
    });
  }


  /// CHALLENGES
  Future<void> _persistChallenges() async {
    final _ = await _challengeRepository.persistChallenges(_challenges);
  }

  Future<void> _retrieveChallenges() async {
    final result = await _challengeRepository.retrieveChallenges();
    result.fold((l) => null, (data) => _challenges = data);
  }

  /// USER CHALLENGE
  Future<void> _persistUserChallenge() async {
    final _ = await _challengeRepository.persistUserChallenge(_userChallenge);
  }

  Future<void> _retrieveUserChallenge() async {
    final result = await _challengeRepository.retrieveUserChallenge();
    result.fold((l) => null, (data) => _userChallenge = data);
  }

  /// SESSION ACTIVITIES
  Future<void> _persistSessionActivities() async {
    final _ = await _challengeRepository.persistSessionActivities(_sessionHistory);
  }

  Future<void> retrieveSessionActivities() async {
    final result = await _challengeRepository.retrieveSessionActivities();
    result.fold((l) => null, (data) => _sessionHistory = data);
  }

  /// ACHIEVEMENTS
  Future<void> _persistAchievements() async {
    final _ = await _challengeRepository.persistAchievements(_challengeAchievement);
  }

  Future<void> _retrieveAchievements() async {
    final result = await _challengeRepository.retrieveAchievements();
    result.fold((l) => null, (data) => _challengeAchievement = data);
  }

  initState() async {
    await _retrieveChallenges();
    await _retrieveUserChallenge();
    await _retrieveAchievements();
  }

  @override
  void dispose() {
    _participantSubscription?.cancel();
    _userChallengeSubscription?.cancel();
    super.dispose();
  }
}