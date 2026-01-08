
import 'package:new_version_plus/new_version_plus.dart';

class AppVersionService {
  static final AppVersionService _appVersionService = AppVersionService._internal();
  factory AppVersionService() => _appVersionService;
  AppVersionService._internal();

  static late NewVersionPlus _newVersionPlus;

  Future<VersionStatus?> getAppVersionStatus() async{
    try{
      return await _newVersionPlus.getVersionStatus();
    }catch(e){
      return null;
    }
  }

  void init(){
    _newVersionPlus = NewVersionPlus(
      androidHtmlReleaseNotes: true,
    );
  }

}