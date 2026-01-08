

import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/services/logger_service.dart';
import '../../domain/models/goal_statistics/goal_statistics_model.dart';

abstract class GoalLocalDatasource{
  Future<void> persistStatistics(GoalStatisticsModel goals);
  Future<GoalStatisticsModel> retrieveStatistics();
}

class GoalLocalDatasourceImpl extends GoalLocalDatasource{
  GoalLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistStatistics(GoalStatisticsModel goals) async{
    await localStorageService.encodeAndWrite('goalStatistics', goals.toJson());
    ZLoggerService.logOnInfo('PERSISTING GOAL STATISTICS');
  }

  @override
  Future<GoalStatisticsModel> retrieveStatistics() async{
    final data = await localStorageService.decodeAndReadMap('goalStatistics');
    ZLoggerService.logOnInfo('RETRIEVING GOAL STATISTICS');
    return GoalStatisticsModel.fromJson(data);
  }

}