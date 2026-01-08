


import '../../../../../../core/services/local_storage_service.dart';
import '../../../../../../core/services/logger_service.dart';
import '../../../domain/friends/friend_model.dart';
import '../../../domain/step_count/step_count_model.dart';

abstract class StepLocalDatasource{
  Future<void> persistFriends(List<FriendModel> friends);
  Future<List<FriendModel>> retrieveFriends();
  Future<void> persistSensorStepCount(StepCountModel model);
  Future<StepCountModel> retrieveSensorStepCount();
}

class StepLocalDatasourceImpl extends StepLocalDatasource{
  StepLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistFriends(List<FriendModel> friends) async{
    await localStorageService.write('userFriends', FriendModel.encode(friends));
    ZLoggerService.logOnInfo('PERSISTING USER FRIENDS');
  }

  @override
  Future<List<FriendModel>> retrieveFriends() async{
    var data = await localStorageService.read('userFriends');
    ZLoggerService.logOnInfo('RETRIEVING USER FRIENDS');
    return FriendModel.decode(data?? '');
  }

  @override
  Future<void> persistSensorStepCount(StepCountModel model) async{
    await localStorageService.encodeAndWrite('sensorStepCount', model.toJson());
    ZLoggerService.logOnInfo('PERSISTING SENSOR STEP COUNT');
  }

  @override
  Future<StepCountModel> retrieveSensorStepCount() async{
    final data = await localStorageService.decodeAndReadMap('sensorStepCount');
    ZLoggerService.logOnInfo('RETRIEVING SENSOR STEP COUNT');
    return StepCountModel.fromJson(data);
  }

}