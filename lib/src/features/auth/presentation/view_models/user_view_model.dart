
import 'dart:collection';

import 'package:fitness/src/features/home/presentation/view_models/bottom_nav_view_model.dart';
import 'package:fitness/src/features/space/presentation/view_models/subscription_view_model.dart';
import 'package:fitness/src/shared_widgets/modals/success_modal_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/common.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/services/background_task_service.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../../../../core/services/logger_service.dart';
import '../../../../../core/services/push_notification_service.dart';
import '../../../../../core/services/socket_service.dart';
import '../../../../../core/utils/helper_util.dart';
import '../../../../../core/utils/media_file_util.dart';
import '../../../../../core/utils/share_link_util.dart';
import '../../../../../core/view_models/base_view_model.dart';
import '../../../../shared_widgets/modals/error_modal_content.dart';
import '../../../space/domain/packages/package_model.dart';
import '../../../step/domain/friends/friend_model.dart';
import '../../../step/presentation/view_models/steps_view_model.dart';
import '../../data/repositories/user_repository.dart';
import '../../domain/models/age_range/age_range_model.dart';
import '../../domain/models/country/country_model.dart';
import '../../domain/models/gender/gender_model.dart';
import '../../domain/models/user/user_model.dart';

class UserViewModel extends BaseViewModel{
  final _userRepository = sl.get<UserRepository>();

  UserModel _user = UserModel.initial();
  String _usernameAvailable = '';
  List<GenderModel> _genders = [];
  List<AgeRangeModel> _ageRanges = [];
  List<CountryModel> _countries = [];
  List<CountryModel> _filteredCountries = [];
  Map<String, dynamic> _otpData = {};
  static String _resendOtpCode = '';

  set setUser(UserModel user){
    _user = user;
    notifyListeners();
    _persistUser();
  }
  set setUserWithoutNotify(UserModel user){
    _user = user;
  }

  UserModel get getUser => _user;

  void setOTPData(Map<String, dynamic> data){
    _otpData = data;
  }
  Map<String, dynamic> _signupRequestBody = {};

  void setSignupRequestBody(Map<String, dynamic> request){
    _signupRequestBody = {..._signupRequestBody, ...request};
  }

  UnmodifiableMapView<String, dynamic> get getSignupRequestBody => UnmodifiableMapView(_signupRequestBody);

  UnmodifiableMapView<String, dynamic> get getOTPData => UnmodifiableMapView(_otpData);

  set setResendOtpCode(String code){
    _resendOtpCode = code;
  }

  String get getResendOtpCode => _resendOtpCode;

  /// USER AUTHENTICATIONS
  Future<void> authentication(BuildContext context, {String type = 'login', required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    final token = await sl.get<PushNotificationService>().getFcmToken();
    requestBody['pnCode'] = token;

    final result = type == 'login'?
    await _userRepository.login(requestBody: requestBody)
        :
    await _userRepository.signup(requestBody: requestBody);
    if(context.mounted) {AppNavigator.pop(context);}

    result.fold((failure){
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(failure),
          ),
        );
      });
    }, (user){
      setUser = user;
      AppNavigator.go(context, '/${AppRoute.homeScreen}');
    });
  }

  /// FORGOT PASSWORD
  Future<void> forgotPassword(BuildContext context, {bool isResend = false, required Map<String, dynamic> requestBody}) async{
    if(!isResend) AppDialog.loadingDialog(context);

    final result = await _userRepository.forgotPassword(requestBody: requestBody);

    if(context.mounted && !isResend) {AppNavigator.pop(context);}

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });

    }, (right) {
      print(right);
      setResendOtpCode = right;
      if(isResend) return;
      AppNavigator.pushNamed(context, AppRoute.verifyOTPScreen, extra: right);
    });
  }

  /// RESET PASSWORD
  Future<void> resetPassword(BuildContext context, {bool inApp = false, required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    final result = await _userRepository.resetPassword(requestBody: requestBody);

    if(context.mounted) {AppNavigator.pop(context);}

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });

    }, (right) {
      if(right){
        AppDialog.popUpModal(
          context,
          modalContent: SuccessModalContent(
            title: 'Reset Password',
            message: inApp? 'Your password is reset':'Your password is reset.\nYou can login now',
            onButtonPressed: (){
              if(inApp){
                AppNavigator.pop(context);
                AppNavigator.pop(context);
                return;
              }
              AppNavigator.go(AppNavigator.navigatorContext, '/${AppRoute.onboardingScreen}');
            },
          ),
        );
      }
    });
  }

  ///SIGN UP OTP
  Future<void> signUpOTP(BuildContext context, { required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    final result = await _userRepository.signUpOTP(requestBody: requestBody);

    if(context.mounted) AppNavigator.pop(context);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });

    }, (right) {
      AppNavigator.pushNamed(context, AppRoute.verifyOTPScreen, extra: right);
    });
  }

  /// CHECK USERNAME EXISTENCE
  String get getUsernameAvailableStatus => _usernameAvailable;
  void setUsernameAvailable(String value, [bool notify = false]){
    _usernameAvailable = value;
    if(notify) notifyListeners();
  }

  Future<void> verifyUsername(BuildContext context, {required String username}) async{
    setUsernameAvailable('');
    setLoading(true, component: 'verifyUsername');
    final result = await _userRepository.verifyUsername(username: username);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        setUsernameAvailable(FailureToMessage.mapFailureToMessage(left));
        setLoading(false, component: 'verifyUsername');
      });

    }, (right) {
      setUsernameAvailable(kAvailable);
      setLoading(false, component: 'verifyUsername');
    });
  }

  /// FETCH GENDERS
  UnmodifiableListView<GenderModel> get getGenders => UnmodifiableListView(_genders);

  set setGenders(List<GenderModel> genders){
    _genders = genders;
  }

  Future<void> fetchGenders() async{
    setComponentErrorType = null;
    setLoading(true, component: 'fetchGenders');
    final result = await _userRepository.fetchGenders();

    result.fold((left) {
      setComponentErrorType = {
        'error': FailureToMessage.mapFailureToMessage(left),
        'component': 'fetchGenders',
      };
      setLoading(false, component: 'fetchGenders');

    }, (genders) {
      setGenders = genders;
      setLoading(false, component: 'fetchGenders');
    });
  }

  /// FETCH AGE RANGES
  UnmodifiableListView<AgeRangeModel> get getAgeRanges => UnmodifiableListView(_ageRanges);

  set setAgeRanges(List<AgeRangeModel> ageRanges){
    _ageRanges = ageRanges;
  }

  Future<void> fetchAgeRanges() async{
    setComponentErrorType = null;
    setLoading(true, component: 'fetchAgeRanges');
    final result = await _userRepository.fetchAgeRanges();

    result.fold((left) {
      setComponentErrorType = {
        'error': FailureToMessage.mapFailureToMessage(left),
        'component': 'fetchAgeRanges',
      };
      setLoading(false, component: 'fetchAgeRanges');

    }, (ageRanges) {
      setAgeRanges = ageRanges;
      setLoading(false, component: 'fetchAgeRanges');
    });
  }

  /// FETCH COUNTRIES
  UnmodifiableListView<CountryModel> get getCountries => UnmodifiableListView(_countries);

  set setCountries(List<CountryModel> data){
    _countries = data;
  }

  Future<void> fetchCountries() async{
    setComponentErrorType = null;
    setLoading(true, component: 'fetchCountries');
    final result = await _userRepository.fetchCountries();

    result.fold((left) {
      setComponentErrorType = {
        'error': FailureToMessage.mapFailureToMessage(left),
        'component': 'fetchCountries',
      };
      setLoading(false, component: 'fetchCountries');

    }, (countries) {
      setCountries = countries;
      setLoading(false, component: 'fetchCountries');
    });
  }

  void filterCountry(String query){
    List<CountryModel> filteredCountries = [];
    if(query.isEmpty) {
      filteredCountries = _countries;
    }else{
      filteredCountries = _countries.where((country) => country.name.toLowerCase().contains(query.toLowerCase())).toList();
    }
    _filteredCountries = filteredCountries;
    notifyListeners();
  }

  UnmodifiableListView<CountryModel> get getFilteredCountries => UnmodifiableListView(_filteredCountries);

  /// GET REFERRAL LINK
  Future<void> fetchReferralLink(BuildContext context) async{
    setLoading(true, component: 'referralLink');
    final result = await _userRepository.fetchReferralLink();

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
      setLoading(false, component: 'referralLink');

    }, (right) async{
      if(right.isNotEmpty) _user = _user.copyWith(referralUrl: right);
      await ShareLinkUtil().shareTextToSocial(
        context,
        text: right,
      );
      setLoading(false, component: 'referralLink');
    });
  }

  /// MAKING REFERRER A FRIEND
  Future<void> makeFriend(BuildContext context, String referralCode) async{
    AppDialog.loadingDialog(context);

    await sl.get<LocalStorageService>().delete('referralCode');

    final result = await _userRepository.makeFriend(referralCode);

    if(context.mounted) AppNavigator.pop(context);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (right) async{
      AppDialog.popUpModal(
        context,
        modalContent: const SuccessModalContent(
          title: 'Friend added!',
          message: 'You\'ve just added a new friend',
          buttonText: 'Okay',
        ),
      );
    });
  }

  /// REMOVE A FRIEND
  Future<void> removeFriend(BuildContext context, FriendModel friend) async{
    AppDialog.loadingDialog(context);

    final result = await _userRepository.removeFriend(friend.id);

    if(context.mounted) AppNavigator.pop(context);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (right) async{
      context.read<StepsViewModel>().removeFriends(friend.id);
      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'Friend removed!',
          message: 'You\'ve just removed ${friend.username} from your friends.',
          buttonText: 'Okay',
          onButtonPressed: (){
            AppNavigator.of(context)..pop()..pop()..pop();
          },
        ),
      );
    });
  }

  /// UPDATED USER INFO
  Future<void> updateUser(BuildContext context, {required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    final result = await _userRepository.updateUser(requestBody: requestBody);

    if(context.mounted) AppNavigator.pop(context);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (user) async{
      setUser = user;
      AppDialog.showSuccessAlert(context, 'Updated', mainAxisSize: MainAxisSize.min);
    });
  }

  /// UPDATED USER PROFILE PHOTO
  Future<void> updateProfilePhoto(BuildContext context, {required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    if(requestBody['profilePhoto']!= null && requestBody['profilePhoto']!=''){
      final photo = await MediaFileUtil.getMultipartFile(requestBody['profilePhoto']);
      requestBody['profilePhoto'] = photo;
    }
    final result = await _userRepository.updateProfilePhoto(requestBody: requestBody);

    if(context.mounted) AppNavigator.pop(context);

    result.fold((left) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppDialog.popUpModal(
          context,
          modalContent: ErrorModalContent(
            errorMessage: FailureToMessage.mapFailureToMessage(left),
          ),
        );
      });
    }, (user) async{
      setUser = user;
      AppDialog.showSuccessAlert(context, 'Uploaded', mainAxisSize: MainAxisSize.min);
    });
  }

  void clearCapturedInfo() {
    _signupRequestBody.clear();
    _otpData.clear();
  }

  /// SIGN OUT
  Future<void> signOut(BuildContext context) async{
    AppDialog.loadingDialog(context);
    context.read<BottomNavViewModel>().selectNavTabWithOutNotify = 0;
    setUserWithoutNotify = UserModel.initial();
    clearCapturedInfo();
    await Future.delayed(const Duration(milliseconds: 500));
    if(context.mounted) AppNavigator.pop(context);
    await LocalStorageService().clearOnLogout();
    disconnectFromSocket();
    BackgroundTaskService().stopService();
    HelperUtil.logOut();
  }



  /// PERSISTING TO LOCAL STORAGE
  Future<void> _retrieveUser() async{
    final result = await _userRepository.retrieveUser();
    result.fold((l) => null, (user) => _user = user);
  }

  Future<void> _persistUser() async{
    final _ = await _userRepository.persistUser(_user);
  }

  Future<bool> isLoggedIn() async => await _userRepository.isLoggedIn();

  initState() async{
    await _retrieveUser();
  }

  /// CONNECTING USER TO SOCKET
  void connectToSocket() {
    SocketService().connect((data){
      ZLoggerService.logOnInfo('SOCKET CONNECTED....');
      SocketService().on('broadcastUser', (data){
        ZLoggerService.logOnInfo('User: $data');
        if(data != null){
          setUser = UserModel.fromJson(data);
          if(!HelperUtil.isIOS){
            final stepProvider = AppNavigator.navigatorContext.read<StepsViewModel>();
            stepProvider.setStepCount = _user.getDailyStep;
          }
        }

        ZLoggerService.logOnInfo('BROADCASTING USER.... $data');
      });

      SocketService().on('broadcastFriends', (data){
        if(data != null){
          AppNavigator.navigatorContext.read<StepsViewModel>().setFriends = FriendList.fromJson(data).list;
        }

        ZLoggerService.logOnInfo('BROADCASTING FRIENDS.... $data');
      });

      SocketService().on('broadcastAvailablePackages', (data){
        if(data != null){
          AppNavigator.navigatorContext.read<SubscriptionViewModel>().setPackages = PackageList.fromJson(data).list;
        }
        ZLoggerService.logOnInfo('BROADCASTING AVAILABLE PACKAGES.... $data');
      });

      SocketService().on('broadcastUserToFriends', (data){
        if(data != null){
          final stepProvider = AppNavigator.navigatorContext.read<StepsViewModel>();
          List<FriendModel> friends = List.from(stepProvider.getFriends);
          final index = friends.indexWhere((friend) => friend.id == data['id']);
          if(index >= 0){
            friends[index] = FriendModel.fromJson(data);
            friends.sort((a, b) => b.getDailyStep.compareTo(a.getDailyStep));
            stepProvider.setFriends = friends;
          }
        }
        ZLoggerService.logOnInfo('BROADCASTING USER TO FRIENDS... $data');
      });
    });
  }

  void disconnectFromSocket() {
    SocketService().disconnect();
    SocketService().onDisconnect();
  }


  @override
  void dispose() {
    disconnectFromSocket();
    super.dispose();
  }

}