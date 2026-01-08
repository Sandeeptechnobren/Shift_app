


import 'package:get_it/get_it.dart';

import 'data/datasources/local/device_local_datasource.dart';
import 'data/datasources/local/subscription_local_datasource.dart';
import 'data/datasources/remote/subscriptions_remote_datasource.dart';
import 'data/repositories/device_repository.dart';
import 'data/repositories/subscription_repository.dart';

void initSpace(){
  final sl = GetIt.instance;
    sl.registerLazySingleton<DeviceLocalDatasource>(() => DeviceLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<DeviceRepository>(() => DeviceRepositoryImpl(deviceLocalDatasource: sl()));

    sl.registerLazySingleton<SubscriptionLocalDatasource>(() => SubscriptionLocalDatasourceImpl(localStorageService: sl()));
    sl.registerLazySingleton<SubscriptionRemoteDatasource>(() => SubscriptionRemoteDatasourceImpl(httpServiceRequester: sl()));
    sl.registerLazySingleton<SubscriptionRepository>(() => SubscriptionRepositoryImpl(subscriptionLocalDatasource: sl(), subscriptionRemoteDatasource: sl()));

}