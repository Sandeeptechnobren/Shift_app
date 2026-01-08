
import 'package:fitness/src/features/goals/goal_injections.dart';
import 'package:fitness/src/features/space/space_injections.dart';
import 'package:get_it/get_it.dart';
import '../../src/features/auth/auth_injections.dart';
import '../../src/features/challenges/challenge_injections.dart';
import '../../src/features/step/step_injections.dart';
import 'app_version_service.dart';
import 'health_service.dart';
import 'http_service_requester.dart';
import 'local_notification_service.dart';
import 'local_storage_service.dart';
import 'push_notification_service.dart';
import 'remote_config_service.dart';


GetIt sl = GetIt.instance;

void setUpGetItServiceLocator(){
  // GeocodingService
  sl.registerSingleton<LocalStorageService>(LocalStorageService());
  sl.registerSingleton<LocalNotificationService>(LocalNotificationService());
  sl.registerLazySingleton<PushNotificationService>(() => PushNotificationService());
  sl.registerLazySingleton<RemoteConfigService>(() => RemoteConfigService());
  sl.registerLazySingleton(() => HttpServiceRequester());
  sl.registerLazySingleton<AppVersionService>(() => AppVersionService());
  sl.registerLazySingleton<HealthService>(() => HealthService());

  initAuth();

  initGoal();

  initSteps();

  initGroups();

  initSpace();

  initChallenge();

}

void setUpGetItServiceLocatorForBackgroundTask(){
  // GeocodingService
  sl.registerSingleton<LocalStorageService>(LocalStorageService());
  sl.registerSingleton<LocalNotificationService>(LocalNotificationService());
  sl.registerLazySingleton<RemoteConfigService>(() => RemoteConfigService());
  sl.registerLazySingleton(() => HttpServiceRequester());

  initSteps();
  initSpace();

}