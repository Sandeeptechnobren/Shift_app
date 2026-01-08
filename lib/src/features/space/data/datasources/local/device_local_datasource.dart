
import '../../../../../../../core/services/local_storage_service.dart';
import '../../../../../../../core/services/logger_service.dart';
import '../../../../../../core/domain/models/connected_device/device_model.dart';

abstract class DeviceLocalDatasource{
  Future<void> persistConnectedDevice(DeviceModel model);
  Future<DeviceModel> retrieveConnectedDevice();
}

class DeviceLocalDatasourceImpl extends DeviceLocalDatasource{
  DeviceLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistConnectedDevice(DeviceModel model) async{
    await localStorageService.encodeAndWrite('connectedDevice', model.toJson());
    ZLoggerService.logOnInfo('PERSISTING CONNECTED DEVICE');
  }

  @override
  Future<DeviceModel> retrieveConnectedDevice() async{
    final data = await localStorageService.decodeAndReadMap('connectedDevice');
    ZLoggerService.logOnInfo('RETRIEVING CONNECTED DEVICE');
    return DeviceModel.fromJson(data);
  }

}