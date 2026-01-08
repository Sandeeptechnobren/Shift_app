
import 'dart:collection';

import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/services/health_service.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/view_models/base_view_model.dart';

import '../../../../../core/constants/common.dart';
import '../../../../../core/domain/models/connected_device/device_model.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../data/repositories/device_repository.dart';

class DeviceViewModel extends BaseViewModel{
  final _spaceRepository = sl.get<DeviceRepository>();

  final List<DeviceModel> _devices = [
    DeviceModel(name: 'Google Fit Service', os: 'android', icon: SvgAsset.googleFit, isConnected: false),
    DeviceModel(name: 'Phone', os: 'ios', icon: SvgAsset.phone, isConnected: false),
    DeviceModel(name: 'Phone', os: 'android', icon: SvgAsset.phone, isConnected: false),
    DeviceModel(name: 'Apple Health', os: 'ios', icon: SvgAsset.appleHealth, isConnected: false),
    DeviceModel(name: 'Apple Watch', os: 'ios', icon: SvgAsset.appleWatch, isConnected: false),
    DeviceModel(name: 'Samsung Health', os: 'android', icon: SvgAsset.samsungHealth, isConnected: false),
    DeviceModel(name: 'Garmin', os: 'android', icon: SvgAsset.garmin, isConnected: false),
    DeviceModel(name: 'Garmin', os: 'ios', icon: SvgAsset.garmin, isConnected: false),
    // DeviceModel(name: 'Fitbit', os: 'android', icon: SvgAsset.fitBit, isConnected: false),
    // DeviceModel(name: 'Fitbit', os: 'ios', icon: SvgAsset.fitBit, isConnected: false),
    DeviceModel(name: 'Withings', os: 'android', icon: SvgAsset.watchSquare, isConnected: false),
    DeviceModel(name: 'Withings', os: 'ios', icon: SvgAsset.watchSquare, isConnected: false),
    DeviceModel(name: 'Xiaomi', os: 'android', icon: SvgAsset.xiaomi, isConnected: false),
    DeviceModel(name: 'Xiaomi', os: 'ios', icon: SvgAsset.xiaomi, isConnected: false),
    DeviceModel(name: 'Other Wearables', os: 'ios', icon: SvgAsset.watchSquare, isConnected: false),
    DeviceModel(name: 'Other Wearables', os: 'android', icon: SvgAsset.watchSquare, isConnected: false),
  ];

  DeviceModel _connectedDevice = DeviceModel.initial();

  List<DeviceModel> get _getAndroidConnectedDevices => _devices.where((obj) => obj.isConnected && obj.os == 'android' ).toList();
  List<DeviceModel> get _getIosConnectedDevices => _devices.where((obj) => obj.isConnected && obj.os == 'ios' ).toList();

  List<DeviceModel> get _getAndroidUnConnectedDevices => _devices.where((obj) => !obj.isConnected && obj.os == 'android'  ).toList();
  List<DeviceModel> get _getIosUnConnectedDevices => _devices.where((obj) => !obj.isConnected && obj.os == 'ios'  ).toList();

  UnmodifiableListView<DeviceModel> get getConnectedDevices => UnmodifiableListView(HelperUtil.isAndroid ? _getAndroidConnectedDevices : _getIosConnectedDevices);
  UnmodifiableListView<DeviceModel> get getUnConnectedDevices => UnmodifiableListView(HelperUtil.isAndroid ? _getAndroidUnConnectedDevices : _getIosUnConnectedDevices);

  Future<void> setConnectedDevices() async{
    if(HelperUtil.isAndroid){
      int index = -1;
      final hasPermission = await sl.get<HealthService>().hasPermissions();
      if(hasPermission){
        index = _devices.indexWhere((obj) => obj.name.toLowerCase() == kGoogleFitService && obj.os == 'android');
      }else{
        index = _devices.indexWhere((obj) => obj.name.toLowerCase() == kPhone && obj.os == 'android');
      }

      for (int i = 0; i < _devices.length; i++) {
        _devices[i] = _devices[i].copyWith(isConnected: false);
      }

      if(index >= 0){
        _devices[index] = _devices[index].copyWith(
          isConnected: true,
        );
      }
    }else{
      int index = -1;
      final available = await sl.get<HealthService>().isStepCountForTodayOnIosAvailable();
      if(available){
        index = _devices.indexWhere((obj) => obj.name.toLowerCase() == kAppleHealth && obj.os == 'ios');
      }else{
        index = _devices.indexWhere((obj) => obj.name.toLowerCase() == kPhone && obj.os == 'ios');
      }

      for (int i = 0; i < _devices.length; i++) {
        _devices[i] = _devices[i].copyWith(isConnected: false);
      }

      if(index >= 0){
        _devices[index] = _devices[index].copyWith(
          isConnected: true,
        );
      }
    }

    setConnectedDevice = _devices.firstWhere((obj) => obj.isConnected && obj.os == (HelperUtil.isIOS? 'ios' : 'android'), orElse: ()=> DeviceModel.initial() );
    notifyListeners();
  }

  Future<void> updateIosConnections(String device) async{
    final index = _devices.indexWhere((obj) => obj.name.toLowerCase() == device && obj.os == 'ios');
    if(index >= 0){
      if(device == kAppleHealth){
        final available = await sl.get<HealthService>().isStepCountForTodayOnIosAvailable();
        _devices[index] = _devices[index].copyWith(
          isConnected: available,
        );
      }else{
        _devices[index] = _devices[index].copyWith(
          isConnected: true,
        );
      }

      for (int i = 0; i < _devices.length; i++) {
        if (_devices[i].name.toLowerCase() != device) {
          _devices[i] = _devices[i].copyWith(isConnected: false);
        }
      }

      setConnectedDevice = _devices[index];
      notifyListeners();
    }
  }

  Future<void> updateAndroidConnections(String device) async{
    final index = _devices.indexWhere((obj) => obj.name.toLowerCase() == device && obj.os == 'android');
    if(index >= 0){
      if(device == kGoogleFitService){
        _devices[index] = _devices[index].copyWith(
          isConnected: await sl.get<HealthService>().hasPermissions(),
        );
      }else{
        final permitted = await sl.get<HealthService>().hasPermissions();
        if(permitted){
          await sl.get<HealthService>().revokePermissions();
        }
        _devices[index] = _devices[index].copyWith(
          isConnected: true,
        );
      }

      for (int i = 0; i < _devices.length; i++) {
        if (_devices[i].name.toLowerCase() != device) {
          _devices[i] = _devices[i].copyWith(isConnected: false);
        }
      }

      setConnectedDevice = _devices[index];
      notifyListeners();
    }
  }

  set setConnectedDevice(DeviceModel model){
    _connectedDevice = model;
    _persistConnectedDevice();
  }

  DeviceModel get getActiveConnectedDevice => _connectedDevice;


  /// PERSIST CONNECTED DEVICE TO LOCAL
  void _persistConnectedDevice() async{
    await _spaceRepository.persistConnectedDevice(_connectedDevice);
  }

  /// RETRIEVE CONNECTED DEVICE FROM LOCAL
  Future<void> _retrieveConnectedDevice() async{
    final result = await _spaceRepository.retrieveConnectedDevice();
    result.fold((l) => null, (model) => _connectedDevice = model);
  }

  initState() async{
    await _retrieveConnectedDevice();
  }

}