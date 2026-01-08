


import 'package:get_it/get_it.dart';

import 'data/datasources/challenge_local_datasource.dart';
import 'data/datasources/challenge_remote_datasource.dart';
import 'data/repositories/challenge_repository.dart';


void initChallenge(){
  final sl = GetIt.instance;
    sl.registerLazySingleton<ChallengeLocalDatasource>(() => ChallengeLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<ChallengeRemoteDatasource>(() => ChallengeRemoteDatasourceImpl(httpServiceRequester: sl()));
    sl.registerLazySingleton<ChallengeRepository>(() => ChallengeRepositoryImpl(challengeLocalDatasource: sl(), challengeRemoteDatasource: sl()));

}