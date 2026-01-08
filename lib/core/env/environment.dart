

import 'env.dart';

class Environment{

  static bool get inDevMode  => !Env.production;

  static String get getLiveBaseUrl => Env.liveBaseUrl;

  static String get getStagingBaseUrl => 'https://fitnexx.onrender.com';    //Env.stagingBaseUrl;


  static String get getBaseUrl => inDevMode? getStagingBaseUrl : getLiveBaseUrl;

  static String get getSocketBaseUrl => Env.socketBaseUrl;
  static String get getSocketStagingBaseUrl => Env.socketStagingBaseUrl;

  static String get getWebsiteUrl => Env.websiteUrl;

  static String get supportWhatsapp => Env.supportWhatsapp;


}