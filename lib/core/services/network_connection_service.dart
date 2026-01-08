
import 'dart:async';

import 'package:fitness/core/services/logger_service.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkConnectionService{
  static Future<bool> get isConnected => InternetConnectionChecker.instance.hasConnection;

  static void checkInternetAvailability(){
    final StreamSubscription<InternetConnectionStatus> listener =
    InternetConnectionChecker.instance.onStatusChange.listen((InternetConnectionStatus status) {
        switch (status) {
          case InternetConnectionStatus.connected:
            ZLoggerService.logOnInfo('Data connection is available.');
            break;
          case InternetConnectionStatus.disconnected:
            ZLoggerService.logOnInfo('You are disconnected from the internet.');
            break;
          case InternetConnectionStatus.slow:
            // TODO: Handle this case.
            throw UnimplementedError();
        }
      },
    );

    // close listener after 30 seconds, so the program doesn't run forever
    // await Future<void>.delayed(const Duration(seconds: 30));
    listener.cancel();
  }
}