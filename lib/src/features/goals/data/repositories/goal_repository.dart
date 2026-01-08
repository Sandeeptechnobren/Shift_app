
import 'package:dartz/dartz.dart';
import 'package:fitness/src/features/goals/domain/models/comparison/comparison_model.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/models/goal_statistics/goal_statistics_model.dart';
import '../datasources/goal_local_datasource.dart';
import '../datasources/goal_remote_datasource.dart';

abstract class GoalRepository{
  Future<Either<Failure, int>> setGoals({required Map<String, dynamic> requestBody});
  Future<Either<Failure, GoalStatisticsModel>> fetchUserAnalytics(String month);
  Future<Either<Failure, ComparisonModel>> fetchComparison(String friendId);

  /// LOCAL DB
  Future<Either<Failure, bool>> persistStatistics(GoalStatisticsModel statistics);
  Future<Either<Failure, GoalStatisticsModel>> retrieveStatistics();
}


class GoalRepositoryImpl extends GoalRepository{
  GoalRepositoryImpl({
    required this.goalRemoteDatasource,
    required this.goalLocalDatasource,
  });

  final GoalRemoteDatasource goalRemoteDatasource;
  final GoalLocalDatasource goalLocalDatasource;



  @override
  Future<Either<Failure, int>> setGoals({required Map<String, dynamic> requestBody}) async{
    try{
      final response = await goalRemoteDatasource.setGoals(requestBody: requestBody);
      return Right(response);
    }catch(e, s){
      CrashService.setCrashKey('goals', 'Setting goals');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistStatistics(GoalStatisticsModel statistics) async{
    try {
      await goalLocalDatasource.persistStatistics(statistics);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting goal statistics to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, GoalStatisticsModel>> retrieveStatistics() async{
    try {
      final response = await goalLocalDatasource.retrieveStatistics();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving goal statistics from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, GoalStatisticsModel>> fetchUserAnalytics(String month) async{
    try{
      final response = await goalRemoteDatasource.fetchUserAnalytics(month);
      return Right(response);
    }catch(e, s){
      CrashService.setCrashKey('goals', 'Fetching monthly graph data');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, ComparisonModel>> fetchComparison(String friendId) async{
    try{
      final response = await goalRemoteDatasource.fetchComparison(friendId);
      return Right(response);
    }catch(e, s){
      CrashService.setCrashKey('statistics', 'Fetching comparison statistics');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

}