import 'dart:async';
import 'dart:collection';
import 'package:fitness/core/domain/models/metadata/pagination_metadata_model.dart';
import 'package:fitness/src/features/step/domain/friends/friend_model.dart';
import 'package:fitness/src/features/step/domain/history/group_history_model.dart';
import 'package:flutter/material.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/utils/media_file_util.dart';
import '../../../../../core/view_models/base_view_model.dart';
import '../../../../shared_widgets/modals/error_modal_content.dart';
import '../../../../shared_widgets/modals/success_modal_content.dart';
import '../../data/repositories/group_repository.dart';
import '../../domain/groups/group_model.dart';
import '../../domain/member_history/member_history_model.dart';

class GroupViewModel extends BaseViewModel {
  final _groupRepository = sl.get<GroupRepository>();
  MemberHistoryModel _groupLeaderboardHistory = MemberHistoryModel.initial();
  MemberHistoryModel _groupMembersHistory = MemberHistoryModel.initial();
  GroupHistoryModel _myGroupHistory = GroupHistoryModel.initial();
  GroupHistoryModel _discoverableGroupHistory = GroupHistoryModel.initial();
  StreamSubscription<FriendModel>? _memberSubscription;

  bool _load = true;

  /// GROUPS
  set setMyGroupHistory(GroupHistoryModel data) {
    final currentPage = _myGroupHistory.metadata.currentPage;
    _myGroupHistory = data;
    notifyListeners();
    if(currentPage == 1) _persistMyGroups();
  }

  set addToMyGroup(GroupModel data) {
    _myGroupHistory = _myGroupHistory.copyWith(
      groups: List.from(_myGroupHistory.groups)..add(data),
    );
    notifyListeners();
    if(_myGroupHistory.metadata.currentPage == 1) _persistMyGroups();
  }

  set updateMyGroup(GroupModel data) {
    _discoverableGroupHistory = _discoverableGroupHistory.copyWith(
      groups: List.from(_discoverableGroupHistory.groups)..removeWhere((group) => group.id == data.id),
    );

    _myGroupHistory = _myGroupHistory.copyWith(
      groups: List.from(_myGroupHistory.groups)..add(data),
    );
    notifyListeners();
    if(_myGroupHistory.metadata.currentPage == 1) _persistMyGroups();
  }

  set removeMyGroups(String id) {
    setMyGroupHistory = _myGroupHistory.copyWith(
      groups: List.from(_myGroupHistory.groups)..removeWhere((group) => group.id == id),
    );
  }

  UnmodifiableListView<GroupModel> get getMyGroups => UnmodifiableListView(_myGroupHistory.groups);
  PaginationMetadataModel get getMyGroupsMeta => _myGroupHistory.metadata;
  bool get isMyGroupsFinish => (_myGroupHistory.metadata.currentPage == _myGroupHistory.metadata.totalPages || _myGroupHistory.metadata.totalPages == 0);

  set removeDiscoverableGroup(String id) {
    _discoverableGroupHistory = _discoverableGroupHistory.copyWith(
      groups: List.from(_discoverableGroupHistory.groups)..removeWhere((group) => group.id == id),
    );
    _persistDiscoverableGroups();
  }

  set setDiscoverableGroupHistory(GroupHistoryModel data) {
    _discoverableGroupHistory = data;
    notifyListeners();
    _persistDiscoverableGroups();
  }

  UnmodifiableListView<GroupModel> get getDiscoverableGroups => UnmodifiableListView(_discoverableGroupHistory.groups);
  PaginationMetadataModel get getDiscoverableGroupMeta => _discoverableGroupHistory.metadata;
  bool get isDiscoverableGroupsFinish => (_discoverableGroupHistory.metadata.currentPage == _discoverableGroupHistory.metadata.totalPages || _discoverableGroupHistory.metadata.totalPages == 0);

  Future<void> fetchMyGroups({int pageNumber = 1}) async {
    setLoading(true, component: 'myGroups');

    final result = await _groupRepository.fetchAllMyGroups(pageNumber: pageNumber);
    result.fold((failure) {
      AppDialog.showErrorAlert(AppNavigator.navigatorContext, FailureToMessage.mapFailureToMessage(failure));
      setLoading(false, component: 'myGroups');
    }, (history) {
      setLoading(false, component: 'myGroups', notify: false);
      if (pageNumber > 1) {
        setMyGroupHistory = _myGroupHistory.copyWith(
          groups: List.from(_myGroupHistory.groups)..addAll(history.groups)..toSet()..toList(),
          metadata: history.metadata,
        );
      } else {
        setMyGroupHistory = history;
      }
    });
  }

  void clearMyGroups() {
    _myGroupHistory = _myGroupHistory.copyWith(
      groups: [],
      metadata: PaginationMetadataModel.initial(),
    );
  }

  void clearDiscoverableGroups() {
    _discoverableGroupHistory = _discoverableGroupHistory.copyWith(
      groups: [],
      metadata: PaginationMetadataModel.initial(),
    );
  }

  Future<void> fetchDiscoverableGroups({int pageNumber = 1}) async {
    setLoading(true, component: 'discoverableGroups');
    final result = await _groupRepository.fetchAllDiscoverableGroups(pageNumber: pageNumber);

    result.fold((failure) {
      AppDialog.showErrorAlert(AppNavigator.navigatorContext, FailureToMessage.mapFailureToMessage(failure));
      setLoading(false, component: 'discoverableGroups');
    }, (history) {
      setLoading(false, component: 'discoverableGroups', notify: false);
      if (pageNumber > 1) {
        setDiscoverableGroupHistory = _discoverableGroupHistory.copyWith(
            groups: List.from(_discoverableGroupHistory.groups)..addAll(history.groups)..toSet()..toList(),
             metadata: history.metadata);
      } else {
        setDiscoverableGroupHistory = history;
      }
    });
  }

  Future<void> createGroup(BuildContext context, {required Map<String, dynamic> requestBody}) async {
    _loadChecker(context);

    if (requestBody['groupImage'] != null && requestBody['groupImage'] != '') {
      final compressedImageFile = await MediaFileUtil.compressAndGetFile(requestBody['groupImage']);
      if (compressedImageFile != null) {
        final photo = await MediaFileUtil.getMultipartFile(compressedImageFile.path);
        requestBody['groupImage'] = photo;
      } else {
        final photo = await MediaFileUtil.getMultipartFile(requestBody['groupImage']);
        requestBody['groupImage'] = photo;
      }
    }

    final result = await _groupRepository.createGroup(requestBody: requestBody);

    if (context.mounted) {
      AppNavigator.pop(context);
      _load = true;
    }

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (group) {
      addToMyGroup = group;
      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'Group has been created',
          message: 'Add a couple of friends and get the group energy going.',
          onButtonPressed: () {
            AppNavigator.of(context)
              ..pop()
              ..pop();
          },
        ),
      );
    });
  }

  Future<void> updateGroup(BuildContext context, {required String groupId, required Map<String, dynamic> requestBody}) async {
    _loadChecker(context);

    if (requestBody['groupImage'] != null && requestBody['groupImage'] != '') {
      final compressedImageFile = await MediaFileUtil.compressAndGetFile(requestBody['groupImage']);
      if (compressedImageFile != null) {
        final photo = await MediaFileUtil.getMultipartFile(compressedImageFile.path);
        requestBody['groupImage'] = photo;
      } else {
        final photo = await MediaFileUtil.getMultipartFile(requestBody['groupImage']);
        requestBody['groupImage'] = photo;
      }
    }

    final result = await _groupRepository.updateGroup(groupId: groupId, requestBody: requestBody);

    if (context.mounted) {
      AppNavigator.pop(context);
      _load = true;
    }
    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (group) {
      updateMyGroup = group;
      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'Group has been updated',
          message: "It's a new group vibe, love it",
          onButtonPressed: () {
            AppNavigator.of(context)
              ..pop()
              ..pop();
          },
        ),
      );
    });
  }

  Future<void> joinGroup(BuildContext context, {required String code, bool isInvite = false}) async {
    LocalStorageService().delete('inviteGroupCode');
    if (isInvite) _loadChecker(context);
    final result = await _groupRepository.joinGroup(code: code);

    if (isInvite && context.mounted) {
      AppNavigator.pop(context);
      _load = true;
    }

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (group) {
      removeDiscoverableGroup = group.id;
      addToMyGroup = group;

      if(!isInvite && group.isPrivate) return;

      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          message: group.isPrivate ? 'Your request to join group is submitted' : 'You have joined this group',
          onButtonPressed: () {
            if (isInvite) {
              AppNavigator.pop(context);
              return;
            }
            AppNavigator.of(context)
              ..pop()
              ..pop();
          },
        ),
      );
    });
  }

  Future<void> leaveGroup(BuildContext context, {FriendModel? member, required Map<String, dynamic> requestBody}) async {
    _loadChecker(context);

    final result = await _groupRepository.leaveGroup(requestBody: requestBody);

    if (context.mounted) {
      AppNavigator.pop(context);
      _load = true;
    }

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (_) {
      final isRemoveOldMember = member != null;
      if (isRemoveOldMember) {
        _removeMemberFromGroup = requestBody['userId'];
      } else {
        removeMyGroups = requestBody['groupId'];
        fetchDiscoverableGroups();
      }
      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'Damn,${isRemoveOldMember ? member.username : 'you'} left the group',
          message: "We will miss you,come back again!",
          onButtonPressed: () {
            if (isRemoveOldMember) {
              AppNavigator.pop(context);
              return;
            }
            AppNavigator.of(context)
              ..pop()
              ..pop();
          },
        ),
      );
    });
  }

  Future<void> deleteGroup(BuildContext context, {required String groupId, required Map<String, dynamic> requestBody}) async {
    _loadChecker(context);

    final result = await _groupRepository.deleteGroup(groupId);

    if (context.mounted) {
      AppNavigator.pop(context);
      _load = true;
    }

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (_) {
      removeMyGroups = groupId;
      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'Group deleted',
          message: "It was good while it lasted",
          onButtonPressed: () {
            AppNavigator.of(context)
              ..pop()
              ..pop();
          },
        ),
      );
    });
  }


  ///GROUP MEMBERS
  set setGroupLeaderboardMembers(MemberHistoryModel history) {
    _groupLeaderboardHistory = history;
    notifyListeners();
  }
  set setGroupMembers(MemberHistoryModel history) {
    _groupMembersHistory = history;
    notifyListeners();
  }

  set _removeMemberFromGroup(String oldMemberId) {
    _groupMembersHistory = _groupMembersHistory.copyWith(
      members: List.from(_groupMembersHistory.members)..removeWhere((member) => member.id == oldMemberId),
    );

    setGroupLeaderboardMembers = _groupLeaderboardHistory.copyWith(
      members: List.from(_groupLeaderboardHistory.members)..removeWhere((member) => member.id == oldMemberId),
    );
  }

  ///GROUP LEADERBOARD MEMBERS
  UnmodifiableListView<FriendModel> get getCurrentGroupLeaderboardMembers => UnmodifiableListView(_groupLeaderboardHistory.members);
  PaginationMetadataModel get getGroupLeaderboardMemberMeta => _groupLeaderboardHistory.meta;
  bool get isLeaderboardMembersFinish => (_groupLeaderboardHistory.meta.currentPage == _groupLeaderboardHistory.meta.totalPages || _groupLeaderboardHistory.meta.totalPages == 0);

  ///GROUP MEMBERS
  UnmodifiableListView<FriendModel> get getCurrentGroupMembers => UnmodifiableListView(_groupMembersHistory.members);
  PaginationMetadataModel get getGroupMembersMeta => _groupMembersHistory.meta;
  bool get isGroupMembersFinish => (_groupMembersHistory.meta.currentPage == _groupMembersHistory.meta.totalPages || _groupMembersHistory.meta.totalPages == 0);


  Future<void> getGroupMembersWith({bool filterOnlyGroupMembers = false, int pageNumber = 1, required String groupId}) async {
    if(pageNumber == 1){
      _groupLeaderboardHistory = _groupLeaderboardHistory.copyWith(
        members: [],
        meta: PaginationMetadataModel.initial(),
      );
      if(filterOnlyGroupMembers){
        _groupMembersHistory = _groupMembersHistory.copyWith(
          members: [],
          meta: PaginationMetadataModel.initial(),
        );
      }
    }
    setLoading(true, component: 'groupLeaderboard');
    final result = await _groupRepository.getGroupMembersWith(pageNumber: pageNumber, groupId: groupId);

    result.fold((left) {
      AppDialog.popUpModal(
        AppNavigator.navigatorContext,
        modalContent: ErrorModalContent(
          errorMessage: FailureToMessage.mapFailureToMessage(left),
        ),
      );
      setLoading(false, component: 'groupLeaderboard');
    }, (history) async {

      setLoading(false, component: 'groupLeaderboard', notify: false);

      if(filterOnlyGroupMembers){
        if (pageNumber > 1) {
          setGroupMembers = _groupMembersHistory.copyWith(
            members: List.from(_groupMembersHistory.members)..addAll(history.members),
            meta: history.meta,
          );
        } else {
          setGroupMembers = _groupMembersHistory.copyWith(
            members: List.from(history.members),
            meta: history.meta,
          );
        }
      }else{
        if (pageNumber > 1) {
          List<FriendModel> members = List.from(_groupLeaderboardHistory.members)..addAll(history.members);
          setGroupLeaderboardMembers = _groupLeaderboardHistory.copyWith(
            members: _sortMembers(members),
            meta: history.meta,
          );
        } else {
          _groupMembersHistory = _groupMembersHistory.copyWith(
            members: List.from(history.members),
            meta: history.meta,
          );
          setGroupLeaderboardMembers = _groupLeaderboardHistory.copyWith(
            members: _sortMembers(List.from(history.members)),
            meta: history.meta,
          );
        }
      }
    });
  }

  void watchLeaderBoardChanges() {
    final result = _groupRepository.watchLeaderBoard();
    result.fold((l) => null, (memberStream) {
      if (_memberSubscription != null) {
        _memberSubscription?.cancel();
      }
      _memberSubscription = memberStream.listen((incomingMember) {
        final foundIndex = _groupLeaderboardHistory.members.indexWhere((member) => member.id == incomingMember.id);
        if (foundIndex > -1) {
          List<FriendModel> members = List.from(_groupLeaderboardHistory.members);
          members[foundIndex] = _groupLeaderboardHistory.members[foundIndex].copyWith(dailySteps: incomingMember.dailySteps);
          setGroupLeaderboardMembers = _groupLeaderboardHistory.copyWith(
            members: _sortMembers(members),
          );
          return;
        }
      });
    });
  }

  List<FriendModel> _sortMembers(List<FriendModel> members) {
    members.sort((pickedMember, nextMember) => nextMember.getDailyStep.compareTo(pickedMember.getDailyStep));
    return members;
  }

  /// LOCAL DB
  Future<void> _persistMyGroups() async {
    final _ = await _groupRepository.persistMyGroups(_myGroupHistory);
  }

  Future<void> _retrieveMyGroups() async {
    final result = await _groupRepository.retrieveMyGroups();
    result.fold((l) => null, (history) => _myGroupHistory = history);
  }

  Future<void> _persistDiscoverableGroups() async {
    final _ = await _groupRepository.persistDiscoverableGroups(_discoverableGroupHistory);
  }

  Future<void> _retrieveDiscoverableGroups() async {
    final result = await _groupRepository.retrieveDiscoverableGroups();
    result.fold((l) => null, (history) => _discoverableGroupHistory = history);
  }

  _loadChecker(BuildContext context) {
    if (_load) {
      AppDialog.loadingDialog(context);
      _load = false;
    }
  }

  initState() async {
    await _retrieveMyGroups();
    await _retrieveDiscoverableGroups();
  }

  @override
  void dispose() {
    _memberSubscription?.cancel();
    super.dispose();
  }
}
