
import 'package:fitness/core/services/logger_service.dart';
import 'package:health/health.dart';

class HealthService{
  static final HealthService _healthService = HealthService._internal();
  factory HealthService() => _healthService;
  HealthService._internal();

  void init() => Health().configure();  //useHealthConnectIfAvailable: true

  final types = [HealthDataType.STEPS];
  final  permissions = [HealthDataAccess.READ];

  Future<void> installHealthConnect() async => await Health().installHealthConnect();


  Future<bool> requestAuthorization() async{
    try{
       return await Health().requestAuthorization(types, permissions: permissions);
    }catch(e){
      return false;
    }
  }

  Future<void> revokePermissions() async{
    try{
        await Health().revokePermissions();
    }catch(e){}
  }

  Future<bool> hasPermissions() async => (await Health().hasPermissions(types, permissions: permissions) ?? false);

  Future<int> getStepCountForToday() async{
    final now = DateTime.now();
    final steps = await Health().getTotalStepsInInterval(
      DateTime(now.year, now.month, now.day),
      DateTime(now.year, now.month, now.day, 23, 59, 59),
    );

    return steps?? 0;
  }

  Future<bool> isStepCountForTodayOnIosAvailable() async{
    final now = DateTime.now();
    final steps = await Health().getTotalStepsInInterval(
      DateTime(now.year, now.month, now.day),
      DateTime(now.year, now.month, now.day, 23, 59, 59),
    );

    return steps != null;
  }

  Future<void> getHealthData() async{
    final now = DateTime.now();
    List<HealthDataPoint> healthData = await Health().getHealthDataFromTypes(
      startTime: DateTime(now.year, now.month, now.day),
      endTime: DateTime(now.year, now.month, now.day, 23, 59, 59),
      types: types,
    );

    ZLoggerService.logOnInfo('####GET HEALTH DATA FROM FIT: $healthData####');
  }

  Future<void> writeHealthData() async{
    final now = DateTime.now();
    final write = await Health().writeHealthData(
      value: 1000,
      unit: HealthDataUnit.COUNT,
      type: HealthDataType.STEPS,
      startTime: now,
      endTime: now,
    );

    ZLoggerService.logOnInfo('####GET HEALTH DATA FROM FIT: $write####');
  }

}