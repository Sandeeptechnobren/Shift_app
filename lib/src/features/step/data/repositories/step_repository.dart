
import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/friends/friend_model.dart';
import '../../domain/step_count/step_count_model.dart';
import '../datasources/local/step_local_datasource.dart';
import '../datasources/remote/step_remote_datasource.dart';

abstract class StepRepository{
  Future<Either<Failure, bool>> syncSteps(int steps, String source, String date);
  Future<Either<Failure, int>> getDailyStep();
  /// LOCAL DB
  Future<Either<Failure, bool>> persistFriends(List<FriendModel> friends);
  Future<Either<Failure, List<FriendModel>>> retrieveFriends();
  Future<Either<Failure, bool>> persistSensorStepCount(StepCountModel model);
  Future<Either<Failure, StepCountModel>> retrieveSensorStepCount();
}


class StepRepositoryImpl extends StepRepository{
  StepRepositoryImpl({
    required this.stepLocalDatasource,
    required this.stepRemoteDatasource,
  });

  final StepLocalDatasource stepLocalDatasource;
  final StepRemoteDatasource stepRemoteDatasource;



  @override
  Future<Either<Failure, bool>> persistFriends(List<FriendModel> friends) async{
    try {
      await stepLocalDatasource.persistFriends(friends);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting user friends to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<FriendModel>>> retrieveFriends() async{
    try {
      final response = await stepLocalDatasource.retrieveFriends();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving user friends from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistSensorStepCount(StepCountModel model) async{
    try {
      await stepLocalDatasource.persistSensorStepCount(model);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting sensor step count to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, StepCountModel>> retrieveSensorStepCount() async{
    try {
      final response = await stepLocalDatasource.retrieveSensorStepCount();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving sensor step count from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> syncSteps(int steps, String source, String date) async{
    try {
      await stepRemoteDatasource.syncSteps(steps: steps, source: source, date: date);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('sync', 'Syncing steps');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, int>> getDailyStep() async{
    try {
      final response = await stepRemoteDatasource.getDailyStep();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('sync', 'Syncing steps');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

}