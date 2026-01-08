


import 'package:get_it/get_it.dart';

import 'data/datasources/local/group_local_datasource.dart';
import 'data/datasources/local/step_local_datasource.dart';
import 'data/datasources/remote/group_remote_datasource.dart';
import 'data/datasources/remote/step_remote_datasource.dart';
import 'data/repositories/group_repository.dart';
import 'data/repositories/step_repository.dart';

void initSteps(){
  final sl = GetIt.instance;
    sl.registerLazySingleton<StepLocalDatasource>(() => StepLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<StepRemoteDatasource>(() => StepRemoteDatasourceImpl(httpServiceRequester: sl()));
    sl.registerLazySingleton<StepRepository>(() => StepRepositoryImpl(stepLocalDatasource: sl(), stepRemoteDatasource: sl()));

}

void initGroups(){
  final sl = GetIt.instance;
    sl.registerLazySingleton<GroupLocalDatasource>(() => GroupLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<GroupRemoteDatasource>(() => GroupRemoteDatasourceImpl(httpServiceRequester: sl()));
    sl.registerLazySingleton<GroupRepository>(() => GroupRepositoryImpl(groupLocalDatasource: sl(), groupRemoteDatasource: sl()));

}