
import 'dart:async';
import 'dart:collection';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/services/health_service.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/features/space/presentation/view_models/device_view_model.dart';
import 'package:intl/intl.dart';
import 'package:pedometer_plus/pedometer_plus.dart';
import 'package:provider/provider.dart';

import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/logger_service.dart';
import '../../../../../core/services/socket_service.dart';
import '../../../../../core/utils/permission_util.dart';
import '../../../../../core/view_models/base_view_model.dart';
import '../../data/repositories/step_repository.dart';
import '../../domain/friends/friend_model.dart';
import '../../domain/step_count/step_count_model.dart';

class StepsViewModel extends BaseViewModel{
  final _stepRepository = sl.get<StepRepository>();
  final _pedometer = Pedometer();
  String _stepChangedStatus = 'unknown';
  String _stepCountAvailableOnDevice = '';
  int _stepCount = 0;
  int _startStepCounter = 0;
  StepCountModel _stepCountModel = StepCountModel.initial();
  Timer? _debounce;
  List<FriendModel> _friends = [];
  DateTime now = DateTime.now();


  String get getStepChangedStatus => _stepChangedStatus;
  int get getStartCounter => _startStepCounter;
  int get getStepCount => _stepCount;
  String get getStepCountAvailability => _stepCountAvailableOnDevice;

  set setStepChangedStatus(String status){
    _stepChangedStatus = status;
    notifyListeners();
  }

  set setStepCount(int stepCount){
    _stepCount = stepCount;
    notifyListeners();
    setLocalStepCount = stepCount;
  }

  set setStepCountModel(StepCountModel stepCountModel){
    _stepCountModel = stepCountModel;
    _persistSensorStepCount();
  }

  StepCountModel get getStepCountModel => _stepCountModel;

  set setLocalStepCount(int dailySteps){
    setStepCountModel = _stepCountModel.copyWith(stepCount: dailySteps);
  }

  set setStartStepCounter(int beginStepCounter){
    _startStepCounter = beginStepCounter;
  }

  void initStepPlatformState() async{
    try{
      if(await PermissionUtil.getMotionPermission()){
        if(HelperUtil.isIOS){
          onIosStreamStepCountForToday();
        }else{
          onAndroidStreamStepCountForToday();
        }
        onStepStatusChanged();
      }else{
        AppDialog.showWarningAlert(AppNavigator.navigatorKey.currentContext!, 'Check your motion permission');
      }
    } catch(e, s){
      ZLoggerService.logOnError('Init Platform State Error', error: e, stackTrace: s);
    }
  }

  /// STEP STATUS
  void onStepStatusChanged() {
    final stepStatusStream = _pedometer.stepStatusStream();
    stepStatusStream.listen(_onStepStatusChanged).onError(_onStepStatusError);
  }

  void _onStepStatusChanged(StepStatus status) {
    setStepChangedStatus = status.name;
    ZLoggerService.logOnInfo('ON STEP CHANGED: $status');
  }

  void _onStepStatusError(error) {
    _stepCountAvailableOnDevice = 'There is an issue with your step tracking sensor.\nYour device might not be supported by step tracking.';
    setStepChangedStatus = 'unknown';
    ZLoggerService.logOnError('On Step Changed Status Error', error: error,);
  }

  /// STEP STREAM
  void onAndroidStreamStepCountForToday() {
    final activeDevice = AppNavigator.navigatorContext.read<DeviceViewModel>().getActiveConnectedDevice;

    final stepCountStream = _pedometer.stepCountStream();
    stepCountStream.listen(activeDevice.name.toLowerCase() == kGoogleFitService ? _onHealthStepsForToday : _onStepCountForAndroid).onError(_onStepCountError);
  }

  /// STEP STREAM FROM PERIOD -- AVAILABLE FOR IOS
  void onIosStreamStepCountForToday() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final stepCountStream = _pedometer.stepCountStreamFrom(
      from: today,
    );

    final activeDevice = AppNavigator.navigatorContext.read<DeviceViewModel>().getActiveConnectedDevice;

    stepCountStream.listen(activeDevice.name.toLowerCase() == kAppleHealth ? _onHealthStepsForToday : _onStepCountForIos).onError(_onStepCountError);
  }

  /// STEP BETWEEN PERIOD -- AVAILABLE FOR IOS
  Future<void> onIosStepCount() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final _ = await _pedometer.getStepCount(
      from: today,
      to: DateTime.now(),
    );
  }

  /// ON STEP COUNT FOR IOS
  void _onStepCountForIos(int step){
    setStepCount = step;

    if(step == 0) return;

    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), (){
      emitStepCount(step);
    });
    ZLoggerService.logOnInfo('LOGGING STEPS ON IOS: $step');
  }

  /// ON STEP COUNT FOR ANDROID
  void _onStepCountForAndroid(int step){
    if(step == 0) return;

    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), (){
      emitStepCount(step);
    });
    ZLoggerService.logOnInfo('LOGGING STEPS ON ANDROID: $step');
  }

  void _onStepCountError(error) {
    ZLoggerService.logOnError('On Step Count Error', error: error,);
  }

  /// GET STEPS FROM HEALTH
  void _onHealthStepsForToday(int step) async{
    final todaySteps = await sl.get<HealthService>().getStepCountForToday();

    setStepCount = todaySteps;

    if(todaySteps == 0) return;

    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), (){
      emitStepCount(todaySteps);
    });
    ZLoggerService.logOnInfo('LOGGING STEPS ON HEALTH: $todaySteps');
  }


  /// EMITTING STEP COUNT
  void emitStepCount(int stepCount){
    final activeDevice = AppNavigator.navigatorContext.read<DeviceViewModel>().getActiveConnectedDevice;
    final source = HelperUtil.isAndroid? (activeDevice.name.toLowerCase() == kGoogleFitService ? 'googleFit': 'phone') : '';
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    SocketService().emit('sendSteps', {
      "steps": stepCount,
      'source': source,
      "date": formattedDate
    });
    ZLoggerService.logOnInfo('EMITTING STEP COUNT');
  }

  /// USER FRIENDS
  UnmodifiableListView<FriendModel> get getFriends => UnmodifiableListView(_friends);
  set setFriends(List<FriendModel> data){
    _friends = data;
    notifyListeners();
    _persistFriends();
  }
  void removeFriends(String friendId){
    _friends.removeWhere((obj) => obj.id == friendId);
    notifyListeners();
    _persistFriends();
  }

  /// RETRIEVE FRIENDS
  Future<void> _retrieveFriends() async{
    final result = await _stepRepository.retrieveFriends();
    result.fold((l) => null, (friends) => _friends = friends);
  }

  /// PERSIST USER FRIENDS
  Future<void> _persistFriends() async{
    final _ = await _stepRepository.persistFriends(_friends);
  }

  /// PERSIST SENSOR STEPS FROM LOCAL
  void _persistSensorStepCount() async{
    await _stepRepository.persistSensorStepCount(_stepCountModel);
  }

  /// RETRIEVE SENSOR STEPS FROM LOCAL
  Future<void> _retrieveSensorStepCount() async{
    final result = await _stepRepository.retrieveSensorStepCount();
    result.fold((l) => null, (model) => _stepCountModel = model);
  }

  initState() async{
    await _retrieveSensorStepCount();
    await _retrieveFriends();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

}