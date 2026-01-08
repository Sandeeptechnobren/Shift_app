import '../env/environment.dart';
import 'git_it_service_locator.dart';
import 'local_storage_service.dart';
import 'remote_config_service.dart';

class ApiConfigService {
  static String get baseURL => RemoteConfigService.getRemoteData.testBaseUrl;
  static String get socketBaseUrl => Environment.inDevMode ? RemoteConfigService.getRemoteData.socketStagingBaseUrl : RemoteConfigService.getRemoteData.socketBaseUrl;

  static Future<Map<String, String>> getHttpHeaders() async {
    Map<String, String> headers = {"Accept": "application/json", "Content-Type": "application/json"};
    String token = await sl.get<LocalStorageService>().getToken();
    if (token.isNotEmpty) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    return headers;
  }

  static Future<Map<String, String>> getHttpFormDataHeaders() async {
    Map<String, String> headers = {"Accept": "application/json", "Content-Type": "multipart/form-data"};
    String token = await sl.get<LocalStorageService>().getToken();
    if (token.isNotEmpty) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    return headers;
  }
}
