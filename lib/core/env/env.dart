import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'LIVE_BASE_URL', obfuscate: true)
  static final String liveBaseUrl = _Env.liveBaseUrl;
  @EnviedField(varName: 'STAGING_BASE_URL', obfuscate: false, defaultValue: 'https://fitnexx.onrender.com')
  static final String stagingBaseUrl = _Env.stagingBaseUrl;
  @EnviedField(varName: 'SOCKET_BASE_URL', obfuscate: true)
  static final String socketBaseUrl = _Env.socketBaseUrl;
  @EnviedField(varName: 'SOCKET_STAGING_BASE_URL', obfuscate: true)
  static final String socketStagingBaseUrl = _Env.socketStagingBaseUrl;
  @EnviedField(varName: 'WEBSITE_URL', obfuscate: true)
  static final String websiteUrl = _Env.websiteUrl;
  @EnviedField(varName: 'PRODUCTION')
  static const bool production = _Env.production;
  @EnviedField(varName: 'SUPPORT_WHATSAPP', obfuscate: true)
  static final String supportWhatsapp = _Env.supportWhatsapp;
}
