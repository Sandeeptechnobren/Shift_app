import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/friends/friend_model.dart';
import '../../domain/groups/group_model.dart';
import '../../domain/history/group_history_model.dart';
import '../../domain/member_history/member_history_model.dart';
import '../datasources/local/group_local_datasource.dart';
import '../datasources/remote/group_remote_datasource.dart';

abstract class GroupRepository {
  Future<Either<Failure, GroupModel>> createGroup({required Map<String, dynamic> requestBody});
  Future<Either<Failure, GroupModel>> updateGroup({required String groupId, required Map<String, dynamic> requestBody});
  Future<Either<Failure, GroupModel>> joinGroup({required String code});
  Future<Either<Failure, GroupHistoryModel>> fetchAllDiscoverableGroups({required int pageNumber});
  Future<Either<Failure, GroupHistoryModel>> fetchAllMyGroups({required int pageNumber});
  Future<Either<Failure, void>> leaveGroup({required Map<String, dynamic> requestBody});
  Future<Either<Failure, void>> deleteGroup(String groupId);
  Future<Either<Failure, MemberHistoryModel>> getGroupMembersWith({required int pageNumber, required String groupId});
  Either<Failure, Stream<FriendModel>> watchLeaderBoard();

  /// LOCAL DB
  Future<Either<Failure, void>> persistMyGroups(GroupHistoryModel history);
  Future<Either<Failure, GroupHistoryModel>> retrieveMyGroups();
  Future<Either<Failure, void>> persistDiscoverableGroups(GroupHistoryModel history);
  Future<Either<Failure, GroupHistoryModel>> retrieveDiscoverableGroups();
}

class GroupRepositoryImpl extends GroupRepository {
  GroupRepositoryImpl({
    required this.groupLocalDatasource,
    required this.groupRemoteDatasource,
  });

  final GroupLocalDatasource groupLocalDatasource;
  final GroupRemoteDatasource groupRemoteDatasource;

  @override
  Future<Either<Failure, GroupModel>> createGroup({required Map<String, dynamic> requestBody}) async {
    try {
      final response = await groupRemoteDatasource.createGroup(requestBody: requestBody);
      return right(response);
    } catch (e, s) {
      CrashService.setCrashKey('Group', 'Create new group.');
      return left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistDiscoverableGroups(GroupHistoryModel history) async {
    try {
      await groupLocalDatasource.persistDiscoverableGroups(history);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting discoverable groups to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, GroupHistoryModel>> retrieveDiscoverableGroups() async {
    try {
      final response = await groupLocalDatasource.retrieveDiscoverableGroups();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving discoverable groups from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistMyGroups(GroupHistoryModel history) async {
    try {
      await groupLocalDatasource.persistMyGroups(history);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting my groups to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, GroupHistoryModel>> retrieveMyGroups() async {
    try {
      final response = await groupLocalDatasource.retrieveMyGroups();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving my groups from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGroup(String groupId) async {
    try {
      final response = await groupRemoteDatasource.deleteGroup(groupId);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'deleting group from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, GroupHistoryModel>> fetchAllDiscoverableGroups({required int pageNumber}) async {
    try {
      final response = await groupRemoteDatasource.fetchAllDiscoverableGroups(pageNumber: pageNumber);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'fetching all discoverable groups from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, GroupHistoryModel>> fetchAllMyGroups({required int pageNumber}) async {
    try {
      final response = await groupRemoteDatasource.fetchAllMyGroups(pageNumber: pageNumber);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'fetching all current user groups from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, GroupModel>> joinGroup({required String code}) async {
    try {
      final response = await groupRemoteDatasource.joinGroup(code: code);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'joining group from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, void>> leaveGroup({required Map<String, dynamic> requestBody}) async {
    try {
      final response = await groupRemoteDatasource.leaveGroup(requestBody: requestBody);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'leaving group from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, GroupModel>> updateGroup({required String groupId, required Map<String, dynamic> requestBody}) async {
    try {
      final response = await groupRemoteDatasource.updateGroup(groupId: groupId, requestBody: requestBody);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups', 'updating group info from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Future<Either<Failure, MemberHistoryModel>> getGroupMembersWith({required int pageNumber, required String groupId}) async {
    try {
      final response = await groupRemoteDatasource.fetchGroupMembersWith(pageNumber: pageNumber, groupId:groupId);
      return right(response);
    } catch (err, s) {
      CrashService.setCrashKey('Groups Members', 'getting group members from remote');
      return left(FailureToMessage.returnLeftError(err, s));
    }
  }

  @override
  Either<Failure, Stream<FriendModel>> watchLeaderBoard() {
    try {
      final stream = groupRemoteDatasource.listenForGroupMemberStepsChange();
      return right(stream);
    } catch (err, st) {
      return left(FailureToMessage.returnLeftError(err, st));
    }
  }
}
