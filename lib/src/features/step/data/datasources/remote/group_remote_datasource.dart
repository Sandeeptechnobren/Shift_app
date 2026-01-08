import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fitness/core/constants/api_routes.dart';
import 'package:fitness/core/services/logger_service.dart';
import 'package:fitness/core/services/socket_service.dart';
import 'package:flutter/foundation.dart';

import '../../../../../../core/errors/error.dart';
import '../../../../../../core/services/http_service_requester.dart';
import '../../../domain/friends/friend_model.dart';
import '../../../domain/groups/group_model.dart';
import '../../../domain/history/group_history_model.dart';
import '../../../domain/member_history/member_history_model.dart';

abstract class GroupRemoteDatasource {
  Future<MemberHistoryModel> fetchGroupMembersWith({required int pageNumber, required String groupId});

  Future<GroupModel> createGroup({required Map<String, dynamic> requestBody});

  ///updates a group details i.e name , descriptions and imageUrl
  Future<GroupModel> updateGroup({required String groupId, required Map<String, dynamic> requestBody});

  ///accepts a group id as path parameter and adds a user to a group
  Future<GroupModel> joinGroup({required String code});

  /// fetches all public groups i.e where private is false
  Future<GroupHistoryModel> fetchAllDiscoverableGroups({required int pageNumber});

  ///accepts a user [id] as a path parameter to fetch groups user has join.
  Future<GroupHistoryModel> fetchAllMyGroups({required int pageNumber});

  ///
  Future<void> leaveGroup({required Map<String, dynamic> requestBody});

  ///makes a request to delete a group.
  ///user ([groupId]) must be the its creator.
  ///
  ///Accepts :- [groupId]  as path parameter.
  Future<void> deleteGroup(String groupId);

  Stream<FriendModel> listenForGroupMemberStepsChange();
}

class GroupRemoteDatasourceImpl implements GroupRemoteDatasource {
  GroupRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;

  @override
  Future<GroupModel> createGroup({required Map<String, dynamic> requestBody}) async {
    final formData = FormData.fromMap(requestBody);

    final response = await httpServiceRequester.postFormDataRequest(
      endpoint: ApiRoutes.createGroup,
      requestBody: formData,
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return GroupModel.fromJson(response.data['data'] ?? {});
  }

  @override
  Future<void> deleteGroup(String groupId) async {
    final response = await httpServiceRequester.deleteRequest(
      endpoint: ApiRoutes.deleteGroup(groupId),
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['data'] ?? '');
    }
    return;
  }

  @override
  Future<GroupModel> joinGroup({required String code}) async {
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.joinGroup(code),
      requestBody: {}
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return GroupModel.fromJson(body['data']);
  }

  @override
  Future<void> leaveGroup({required Map<String, dynamic> requestBody}) async {
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.leaveGroup,
      requestBody: requestBody,
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['data'] ?? '');
    }
  }

  @override
  Future<GroupModel> updateGroup({required String groupId, required Map<String, dynamic> requestBody}) async {
    final response = await httpServiceRequester.putFormDataRequest(
      endpoint: ApiRoutes.updateGroup(groupId),
      requestBody: FormData.fromMap(requestBody),
    );

    if (kDebugMode) {
      ZLoggerService.logOnDebug(response.data);
    }

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['data'] ?? '');
    }

    return GroupModel.fromJson(response.data['data'] ?? {});
  }

  @override
  Future<GroupHistoryModel> fetchAllDiscoverableGroups({required int pageNumber}) async {
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getAllPublicGroups,
      queryParam: {
        'page': pageNumber,
        'size': 10
      }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return GroupHistoryModel.fromJson({
      'groups': body['data']['discoverableGroups']?? [],
      'metadata': body['data']['meta'],
    });
  }

  @override
  Future<GroupHistoryModel> fetchAllMyGroups({required int pageNumber}) async {
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getAllMyGroups,
        queryParam: {
          'page': pageNumber,
          'size': 30
        }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return GroupHistoryModel.fromJson({
      'groups': body['data']['userGroups']?? [],
      'metadata': body['data']['meta'],
    });
  }

  @override
  Future<MemberHistoryModel> fetchGroupMembersWith({required int pageNumber, required String groupId}) async {
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getGroupMembers(groupId),
      queryParam: {
        'page': pageNumber,
        'size': 20,
      }
    );

    var body = response.data;
    if (body['success'] == false) {
      throw ServerException(message: body['message'] ?? '');
    }

    return MemberHistoryModel.fromJson((body['data']?? {}));
  }

  @override
  Stream<FriendModel> listenForGroupMemberStepsChange() {
    StreamController<FriendModel> controller = StreamController<FriendModel>();
    SocketService().on("broadcastUserToGroupMembers", (data) {
      if(data != null) {
        controller.add(FriendModel.fromJson(data as Map<String, dynamic>));
      }
    });
    return controller.stream;
  }
}
