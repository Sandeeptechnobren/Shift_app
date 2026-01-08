


import 'package:get_it/get_it.dart';

import 'data/datasources/goal_local_datasource.dart';
import 'data/datasources/goal_remote_datasource.dart';
import 'data/repositories/goal_repository.dart';

void initGoal(){
  final sl = GetIt.instance;
    sl.registerLazySingleton<GoalRemoteDatasource>(() => GoalRemoteDatasourceImpl(httpServiceRequester: sl()));
    sl.registerLazySingleton<GoalLocalDatasource>(() => GoalLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<GoalRepository>(() => GoalRepositoryImpl(goalRemoteDatasource: sl(), goalLocalDatasource: sl()));

}