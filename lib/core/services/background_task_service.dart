
import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/services/local_storage_service.dart';
import 'package:fitness/core/services/logger_service.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:intl/intl.dart';
import 'package:pedometer_plus/pedometer_plus.dart';

import '../../firebase_options.dart';
import '../../src/features/space/data/repositories/device_repository.dart';
import '../../src/features/step/data/repositories/step_repository.dart';
import '../../src/features/step/domain/step_count/step_count_model.dart';
import '../domain/models/connected_device/device_model.dart';
import '../utils/helper_util.dart';
import 'git_it_service_locator.dart';
import 'health_service.dart';
import 'remote_config_service.dart';

class BackgroundTaskService{
  static final BackgroundTaskService _socketService = BackgroundTaskService._internal();
  factory BackgroundTaskService() => _socketService;
  BackgroundTaskService._internal();



  Future<bool> startService() async{
    final service = FlutterBackgroundService();
    return service.startService();
  }

  Future<void> startOrStopService() async{
    final service = FlutterBackgroundService();
    final isRunning = await service.isRunning();
    if(isRunning){
      service.invoke("stopService");
    }else{
      service.startService();
    }
  }

  void stopService() => FlutterBackgroundService().invoke("stopService");

  void startForeground() => FlutterBackgroundService().invoke("setAsForeground");
  void startBackground() => FlutterBackgroundService().invoke("setAsBackground");

}

class StepBackgroundTask{

  final _pedometer = Pedometer();
  StepCountModel _stepCountModel = StepCountModel.initial();
  DeviceModel _deviceModel = DeviceModel.initial();

  Future<bool> isLoggedIn() async => (await LocalStorageService().getToken()).isNotEmpty;
  DateTime now = DateTime.now();

  Future<void> initializeUtilities() async{
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await sl.get<RemoteConfigService>().init();
    await _retrieveSensorStepCount();
    await _retrieveConnectedDevice();
  }

  set setStepCountModel(StepCountModel stepCountModel){
    _stepCountModel = stepCountModel;
    _persistSensorStepCount();
  }

  StepCountModel get getStepCountModel => _stepCountModel;

  /// START LISTENING TO SENSOR
  Future<void> syncDeviceSteps() async{
    try{
      if(HelperUtil.isIOS){
        _deviceModel.name.toLowerCase() == kAppleHealth ? await _healthSyncStepsForToday() : await _iosSyncStepsForToday();
      }else{
        _deviceModel.name.toLowerCase() == kGoogleFitService ? await _healthSyncStepsForToday() : _onAndroidStreamStepCountForToday();
      }
    } catch(e, s){
      ZLoggerService.logOnError('Init Platform State Error In Background', error: e, stackTrace: s);
    }
  }

  /// GET STEPS FROM IOS
  Future<void> _iosSyncStepsForToday() async{
    try{
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final steps = await _pedometer.getStepCount(
        from: today,
        to: now,
      );

      setStepCountModel = _stepCountModel.copyWith(totalSteps: steps, stepCount: steps);
      if(steps > 0){
        await _syncSteps(steps);
      }
      ZLoggerService.logOnInfo('LOGGING STEPS ON IOS IN BACKGROUND: $steps');
    }catch(e){}
  }

  /// ON STEP COUNT FOR ANDROID
  void _onAndroidStreamStepCountForToday() {
   try{
     final stepCountStream = _pedometer.stepCountStream();
     stepCountStream.listen(_onStepCountForAndroid);
   }catch(e){}
  }

  void _onStepCountForAndroid(int step) async{
    if(step > 0){
      await _syncSteps(step);
    }
    ZLoggerService.logOnInfo('LOGGING STEPS ON ANDROID IN BACKGROUND: ${_stepCountModel.stepCount}');
  }

  /// GET STEPS FROM HEALTH
  Future<void> _healthSyncStepsForToday() async{
    try{
      final todaySteps = await sl.get<HealthService>().getStepCountForToday();
      setStepCountModel = _stepCountModel.copyWith(
        totalSteps: todaySteps,
        stepCount: todaySteps,
      );
      if(todaySteps > 0){
        await _syncSteps(todaySteps);
      }
      ZLoggerService.logOnInfo('LOGGING STEPS ON ${HelperUtil.getOSPlatform} HEALTH IN BACKGROUND: $todaySteps');
    }catch(e){}
  }

  /// SYNCING STEP COUNT
  Future<void> _syncSteps(int stepCount) async{
    final source = HelperUtil.isAndroid? (_deviceModel.name.toLowerCase() == kGoogleFitService? 'googleFit': 'phone') : '';
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    await sl.get<StepRepository>().syncSteps(stepCount, source, formattedDate);
    ZLoggerService.logOnInfo('SYNCING STEP COUNT IN BACKGROUND');
  }

  /// PERSIST SENSOR STEPS FROM LOCAL
  void _persistSensorStepCount() async{
    await sl.get<StepRepository>().persistSensorStepCount(_stepCountModel);
  }

  /// RETRIEVE SENSOR STEPS FROM LOCAL
  Future<void> _retrieveSensorStepCount() async{
    final result = await sl.get<StepRepository>().retrieveSensorStepCount();
    result.fold((l) => null, (model) => _stepCountModel = model);
  }

  /// RETRIEVE CONNECTED DEVICE FROM LOCAL
  Future<void> _retrieveConnectedDevice() async{
    final result = await sl.get<DeviceRepository>().retrieveConnectedDevice();
    result.fold((l) => null, (model) => _deviceModel = model);
  }
}