
import 'dart:developer';

import 'package:firebase_remote_config/firebase_remote_config.dart';

import '../env/environment.dart';


class RemoteConfigService{
  static final RemoteConfigService _remoteConfigService = RemoteConfigService._internal();
  factory RemoteConfigService() => _remoteConfigService;
  RemoteConfigService._internal();

  static final FirebaseRemoteConfig _firebaseRemoteConfig = FirebaseRemoteConfig.instance;
  static late RemoteConfigModel _configDataModel;


   Future<void> init() async {
    try{
      await _firebaseRemoteConfig.ensureInitialized();
      await _firebaseRemoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 30),
        minimumFetchInterval: Environment.inDevMode? const Duration(seconds: 20) : const Duration(hours: 2),
      ));

      await _firebaseRemoteConfig.setDefaults(<String, dynamic>{
        'baseUrl': Environment.getLiveBaseUrl,
        'testBaseUrl': Environment.getStagingBaseUrl,
        'socketBaseUrl': Environment.getSocketBaseUrl,
        'socketStagingBaseUrl': Environment.getSocketStagingBaseUrl,
        'websiteUrl': Environment.getWebsiteUrl,
        'ginaMessage': 'Well done! You were able to fight through till the end of the challenge. The winner will be announced on my social media platforms, so SLAY tuned!'
      });

      await _firebaseRemoteConfig.fetchAndActivate();
      _configDataModel = RemoteConfigModel.fromJson({
        'baseUrl': _firebaseRemoteConfig.getString('baseUrl'),
        'testBaseUrl': 'https://fitnexx.onrender.com',  //_firebaseRemoteConfig.getString('testBaseUrl'),
        'socketBaseUrl': _firebaseRemoteConfig.getString('socketBaseUrl'),
        'socketStagingBaseUrl': _firebaseRemoteConfig.getString('socketStagingBaseUrl'),
        'websiteUrl': _firebaseRemoteConfig.getString('websiteUrl'),
        'ginaMessage': _firebaseRemoteConfig.getString('ginaMessage'),
      });

    }catch(e){
      _configDataModel = RemoteConfigModel(
        baseUrl: Environment.getLiveBaseUrl,
        testBaseUrl: Environment.getStagingBaseUrl,
        socketBaseUrl: Environment.getSocketBaseUrl,
        socketStagingBaseUrl: Environment.getSocketStagingBaseUrl,
        websiteUrl: Environment.getWebsiteUrl,
        ginaMessage: 'Well done! You were able to fight through till the end of the challenge. The winner will be announced on my social media platforms, so SLAY tuned!'
      );
      log(e.toString());
    }
  }

   static RemoteConfigModel get getRemoteData => _configDataModel;


}



class RemoteConfigModel {
  final String baseUrl;
  final String testBaseUrl;
  final String socketBaseUrl;
  final String socketStagingBaseUrl;
  final String websiteUrl;
  final String ginaMessage;

  RemoteConfigModel({
    required this.baseUrl,
    required this.testBaseUrl,
    required this.socketBaseUrl,
    required this.socketStagingBaseUrl,
    required this.websiteUrl,
    required this.ginaMessage,
  });

  factory RemoteConfigModel.fromJson(Map<String, dynamic> json) {
    return RemoteConfigModel(
      baseUrl: json['baseUrl'] ?? '',
      testBaseUrl: json['testBaseUrl'] ?? '',
      socketBaseUrl: json['socketBaseUrl'] ?? '',
      socketStagingBaseUrl: json['socketStagingBaseUrl'] ?? '',
      websiteUrl: json['websiteUrl'] ?? '',
      ginaMessage: json['ginaMessage'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'baseUrl': baseUrl,
      'testBaseUrl': testBaseUrl,
      'socketBaseUrl': socketBaseUrl,
      'socketStagingBaseUrl': socketStagingBaseUrl,
      'websiteUrl': websiteUrl,
      'ginaMessage': ginaMessage,
    };
  }

}