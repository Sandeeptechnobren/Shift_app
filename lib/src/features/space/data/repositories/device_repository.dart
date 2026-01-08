
import 'package:dartz/dartz.dart';

import '../../../../../core/domain/models/connected_device/device_model.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../datasources/local/device_local_datasource.dart';

abstract class DeviceRepository{
  /// LOCAL DB
  Future<Either<Failure, bool>> persistConnectedDevice(DeviceModel model);
  Future<Either<Failure, DeviceModel>> retrieveConnectedDevice();
}


class DeviceRepositoryImpl extends DeviceRepository{
  DeviceRepositoryImpl({
    required this.deviceLocalDatasource,
  });

  final DeviceLocalDatasource deviceLocalDatasource;


  @override
  Future<Either<Failure, bool>> persistConnectedDevice(DeviceModel model) async{
    try {
      await deviceLocalDatasource.persistConnectedDevice(model);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting connected device to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, DeviceModel>> retrieveConnectedDevice() async{
    try {
      final response = await deviceLocalDatasource.retrieveConnectedDevice();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving connected device from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

}