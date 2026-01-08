
import 'package:fitness/core/services/local_storage_service.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'api_config_service.dart';
import 'git_it_service_locator.dart';
import 'logger_service.dart';

class SocketService{
  static final SocketService _socketService = SocketService._internal();
  factory SocketService() => _socketService;
  SocketService._internal();

  static late IO.Socket _socket;

  IO.Socket get getSocket => _socket;

  void connect(dynamic Function(dynamic) handler) async{
    ZLoggerService.logOnInfo("message: ${await sl.get<LocalStorageService>().getToken()}");

    _socket = IO.io(ApiConfigService.socketBaseUrl,
      IO.OptionBuilder().setTransports(['websocket'])
          .setExtraHeaders({'authorization': await sl.get<LocalStorageService>().getToken()})
          .build(),
    );

    _socket.onConnect(handler);
  }

  void onReconnect(dynamic Function(dynamic) handler){
    _socket.onReconnect(handler);
  }

  bool get isConnected => _socket.connected;

  void emit(String event, [dynamic data]){
    _socket.emit(event, data);
  }

  void on(String event, dynamic Function(dynamic) handler){
    _socket.on(event, handler);
  }

  void once(String event, dynamic Function(dynamic) handler){
    _socket.once(event, handler);
  }

  void off(String event){
    _socket.off(event, (data) => ZLoggerService.logOnInfo('OFF LISTENING....'));
  }

  void disconnect(){
    _socket.disconnect();
  }

  void onDisconnect(){
    _socket.onDisconnect((data) => ZLoggerService.logOnInfo('SOCKET DISCONNECTED....'));
  }

}