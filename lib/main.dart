import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitness/core/services/health_service.dart';
import 'package:fitness/core/services/logger_service.dart';
import 'package:flash/flash_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';

import 'core/env/environment.dart';
import 'core/routing/app_navigator.dart';
import 'core/services/app_version_service.dart';
import 'core/services/background_task_service.dart';
import 'core/services/crash_service.dart';
import 'core/services/git_it_service_locator.dart';
import 'core/services/local_notification_service.dart';
import 'core/services/push_notification_service.dart';
import 'core/services/remote_config_service.dart';
import 'core/utils/app_theme_util.dart';
import 'firebase_options.dart';
import 'src/features/auth/presentation/view_models/user_view_model.dart';
import 'src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'src/features/goals/presentation/view_models/goal_view_model.dart';
import 'src/features/home/presentation/view_models/bottom_nav_view_model.dart';
import 'src/features/space/presentation/view_models/device_view_model.dart';
import 'src/features/space/presentation/view_models/subscription_view_model.dart';
import 'src/features/step/presentation/view_models/group_view_model.dart';
import 'src/features/step/presentation/view_models/steps_view_model.dart';

Future<void> main() async{
  await runZonedGuarded<Future<void>>(() async{
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    await initializeService();
    setUpGetItServiceLocator();

    await preLoaders();

    runApp(
      DevicePreview(
        enabled: false,
        builder: (context) => MultiProvider(
          providers: [
            ChangeNotifierProvider<BottomNavViewModel>(create: (context) => BottomNavViewModel()),
            ChangeNotifierProvider<UserViewModel>(create: (context) => UserViewModel()),
            ChangeNotifierProvider<GoalViewModel>(create: (context) => GoalViewModel()),
            ChangeNotifierProvider<StepsViewModel>(create: (context) => StepsViewModel()),
            ChangeNotifierProvider<GroupViewModel>(create: (context) => GroupViewModel()),
            ChangeNotifierProvider<DeviceViewModel>(create: (context) => DeviceViewModel()),
            ChangeNotifierProvider<ChallengeViewModel>(create: (context) => ChallengeViewModel()),
            ChangeNotifierProvider<SubscriptionViewModel>(create: (context) => SubscriptionViewModel()),
          ],
          child: const MyApp(),
        ),
      ),
    );
  }, (error, stack) async => await CrashService.recordCrashError(error, stack, fatal: true) );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          locale: DevicePreview.locale(context),
          builder: (context, _) {
            var child = _!;
            child = DevicePreview.appBuilder(context, _);
            child = Toast(navigatorKey: AppNavigator.navigatorKey, child: child);
            return child;
          },
          theme: AppThemeUtil.lightTheme,
          routerConfig: GoRouterConfig.getRouter,
        );
      },
    );
  }
}


Future<void> preLoaders() async{
  try{
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(PushNotificationService.firebaseMessagingBackgroundHandler);
    await sl.get<RemoteConfigService>().init();
    await sl.get<LocalNotificationService>().init();
    sl.get<AppVersionService>().init();
    sl.get<HealthService>().init();
    await CrashService.setCrashlyticsCollectionEnabled(!Environment.inDevMode);
  }catch(e){}
}




Future<void> initializeService() async {
  final service = FlutterBackgroundService();
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'my_foreground',
    'Shift Reminder',
    description:
    'This channel is used for important notifications.',
    importance: Importance.max,
    enableVibration: false,
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await Future.delayed(const Duration(seconds: 1));
    await flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        iOS: DarwinInitializationSettings(),
        android: AndroidInitializationSettings('ic_bg_service_small'),
      ),
    );

    // Request POST_NOTIFICATIONS permission for Android 13 and above
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        final status = await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
        if (status == null || !status) {
          // Handle the case where the permission is not granted\
        }
      }
    }

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    try{
      await service.configure(
        androidConfiguration: AndroidConfiguration(
          onStart: onStart,
          autoStart: true,
          isForegroundMode: true,

          notificationChannelId: 'my_foreground',
          initialNotificationTitle: 'Shift',
          initialNotificationContent: 'Tracking steps',
          foregroundServiceNotificationId: 888,
        ),
        iosConfiguration: IosConfiguration(
          autoStart: true,
          onForeground: onStart,
          onBackground: onIosBackground,
        ),
      );
    }catch(e){}
  });
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  final stepBackgroundTask = StepBackgroundTask();
  if(await stepBackgroundTask.isLoggedIn()){
    setUpGetItServiceLocatorForBackgroundTask();
    await stepBackgroundTask.initializeUtilities();

    await stepBackgroundTask.syncDeviceSteps();

    ZLoggerService.logOnInfo('FLUTTER BACKGROUND SERVICE ON IOS: ${DateTime.now()}');
  }

  return true;
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });


  setUpGetItServiceLocatorForBackgroundTask();

  Timer.periodic(const Duration(minutes: 15), (timer) async {
    if (service is AndroidServiceInstance) {
      final stepBackgroundTask = StepBackgroundTask();
      if(await stepBackgroundTask.isLoggedIn()){
        await stepBackgroundTask.initializeUtilities();

        await stepBackgroundTask.syncDeviceSteps();

        ZLoggerService.logOnInfo('FLUTTER BACKGROUND SERVICE ON ANDROID: ${DateTime.now()}');
      }
    }
  });
}