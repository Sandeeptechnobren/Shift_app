
import '../../../../../../core/services/local_storage_service.dart';
import '../../../../../../core/services/logger_service.dart';
import '../../../domain/history/group_history_model.dart';

abstract class GroupLocalDatasource{
  Future<void> persistDiscoverableGroups(GroupHistoryModel history);
  Future<GroupHistoryModel> retrieveDiscoverableGroups();
  Future<void> persistMyGroups(GroupHistoryModel history);
  Future<GroupHistoryModel> retrieveMyGroups();
}

class GroupLocalDatasourceImpl extends GroupLocalDatasource{
  GroupLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistDiscoverableGroups(GroupHistoryModel history) async{
    await localStorageService.encodeAndWrite('discoverableGroups', history.toJson());
    ZLoggerService.logOnInfo('PERSISTING DISCOVERABLE GROUPS');
  }

  @override
  Future<GroupHistoryModel> retrieveDiscoverableGroups() async{
    final data = await localStorageService.decodeAndReadMap('discoverableGroups');
    ZLoggerService.logOnInfo('RETRIEVING DISCOVERABLE GROUPS');
    return GroupHistoryModel.fromJson(data);
  }

  @override
  Future<void> persistMyGroups(GroupHistoryModel history) async{
    await localStorageService.encodeAndWrite('myGroups', history.toJson());
    ZLoggerService.logOnInfo('PERSISTING MY GROUPS');
  }

  @override
  Future<GroupHistoryModel> retrieveMyGroups() async{
    final data = await localStorageService.decodeAndReadMap('myGroups');
    ZLoggerService.logOnInfo('RETRIEVING MY GROUPS');
    return GroupHistoryModel.fromJson(data);
  }

}