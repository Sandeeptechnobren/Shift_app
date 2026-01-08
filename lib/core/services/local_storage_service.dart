
import 'dart:convert';

import 'package:fitness/core/services/logger_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorageService{

  static final LocalStorageService _localStorage = LocalStorageService._internal();
  factory LocalStorageService() => _localStorage;
  LocalStorageService._internal();

  AndroidOptions _getAndroidOptions() => const AndroidOptions(
    encryptedSharedPreferences: true,
  );

  Future<void> writeToken(String value) async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      await storage.write(key: 'accessToken', value: value);
    }catch(e){}
  }

  Future<String> getToken() async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      String? token = await storage.read(key: 'accessToken');
      return token?? '';
    }catch(e){
      return '';
    }
  }

  Future<void> write(String key, String? value) async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      await storage.write(key: key, value: value);
    }catch(e){}
  }

  Future<String?> read(String key) async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      return await storage.read(key: key);
    }catch(e){
      return null;
    }
  }

  Future<void> delete(String key) async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      await storage.delete(key: key);
    }catch(e){}
  }

  Future<Map<String, dynamic>> decodeAndReadMap(String key) async {
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      String? data = await storage.read(key: key);
      return data == null? {} : jsonDecode(data);
    }catch(e){
      return <String, dynamic>{};
    }
  }

  Future<dynamic> decodeAndRead(String key) async {
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      String? data = await storage.read(key: key);
      return data == null? null : jsonDecode(data);
    }catch(e){
      return null;
    }
  }

  Future<void> encodeAndWrite(String key, dynamic value) async{
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      await storage.write(key: key, value: jsonEncode(value));
    }catch(e){}
  }

  Future<void> clearAll() async {
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      await storage.deleteAll();
    }catch(e){
      ZLoggerService.logOnInfo('Clear: $e');
    }
  }

  Future<Map<String, String>?> readAll() async {
    try{
      final storage = FlutterSecureStorage(aOptions: _getAndroidOptions());
      return await storage.readAll();
    }catch(e){
      ZLoggerService.logOnInfo('Clear: $e');
      return null;
    }
  }

  Future<void> clearOnLogout() async{
    try{
      await clearAll();
    }catch(e){
      ZLoggerService.logOnInfo('Clear: $e');
    }
  }

  Future<void> reconcileStorage() async{
    try{
      final hasReconcile = (await read('reconcile')) == 'yes';
      if(!hasReconcile){
        final token = await getToken();
        await clearAll();
        await writeToken(token);
        await write('reconcile', 'yes');
      }
    }catch(e){}
  }


}