import 'package:dio/dio.dart';
import 'package:fitness/core/services/logger_service.dart';

import '../../../../../core/constants/api_routes.dart';
import '../../../../../core/errors/error.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/http_service_requester.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../../domain/models/age_range/age_range_model.dart';
import '../../domain/models/country/country_model.dart';
import '../../domain/models/gender/gender_model.dart';
import '../../domain/models/user/user_model.dart';

abstract class UserRemoteDatasource{
  Future<UserModel> signup({required Map<String, dynamic> requestBody});
  Future<UserModel> login({required Map<String, dynamic> requestBody});
  Future<bool> verifyUsername({ required String username });
  Future<List<GenderModel>> fetchGenders();
  Future<List<AgeRangeModel>> fetchAgeRanges();
  Future<List<CountryModel>> fetchCountries();
  Future<String> fetchReferralLink();
  Future<bool> makeFriend(String referralCode);
  Future<bool> removeFriend(String friendId);
  Future<UserModel> updateUser({required Map<String, dynamic> requestBody});
  Future<UserModel> updateProfilePhoto({required Map<String, dynamic> requestBody});
  Future<String> forgotPassword({ required Map<String, dynamic> requestBody });
  Future<bool> resetPassword({ required Map<String, dynamic> requestBody });
  Future<String> signUpOTP({required Map<String, dynamic> requestBody});
}

class UserRemoteDatasourceImpl extends UserRemoteDatasource{

  UserRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;



  @override
  Future<UserModel> signup({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.signup,
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    var token = body['data']['accessToken'];
    await sl.get<LocalStorageService>().delete('accessToken');
    await sl.get<LocalStorageService>().writeToken(token??'');
    return UserModel.fromJson(response.data['data']?? {});
  }

  @override
  Future<String> signUpOTP({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.signUpOTP,
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return body['data']?['code']?? '';
  }

  @override
  Future<UserModel> login({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.login,
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    var token = body['data']['accessToken'];
    ZLoggerService.logOnInfo("token: $token");
    await sl.get<LocalStorageService>().writeToken(token??'');
    return UserModel.fromJson(response.data['data']?? {});
  }

  @override
  Future<List<GenderModel>> fetchGenders() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getGenders,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return GenderList.fromJson(body['data']).list;
  }

  @override
  Future<List<AgeRangeModel>> fetchAgeRanges() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getAgeRanges,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return AgeRangeList.fromJson(body['data']).list;
  }

  @override
  Future<bool> verifyUsername({required String username}) async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.checkUsername(username),
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return true;
  }

  @override
  Future<String> fetchReferralLink() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getUserReferralLink,
    );
    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return body['data']['referralUrl']?? '';
  }

  @override
  Future<bool> makeFriend(String referralCode) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.makeFriend(referralCode),
      requestBody: {}
    );
    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

  @override
  Future<bool> removeFriend(String friendId) async{
    final response = await httpServiceRequester.deleteRequest(
      endpoint: ApiRoutes.removeFriend(friendId),
      requestBody: {}
    );
    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

  @override
  Future<UserModel> updateUser({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.putRequest(
      endpoint: ApiRoutes.profileUpdate,
      requestBody: requestBody,
    );
    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return UserModel.fromJson(body['data']?? {});
  }

  @override
  Future<UserModel> updateProfilePhoto({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.postFormDataRequest(
      endpoint: ApiRoutes.updateProfilePhoto,
      requestBody: FormData.fromMap(requestBody),
    );
    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return UserModel.fromJson(body['data']?? {});
  }

  @override
  Future<List<CountryModel>> fetchCountries() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getCountries,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return CountryList.fromJson(body['data']).list;
  }

  @override
  Future<String> forgotPassword({ required Map<String, dynamic> requestBody }) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.forgotPassword,
      requestBody: requestBody,
    );
    var body = response.data;
    if(body['success'] != null && !body['success']){
      throw ServerException(message: body['message']?? '');
    }

    return body['data']['code'];
  }

  @override
  Future<bool> resetPassword({ required Map<String, dynamic> requestBody }) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.resetPassword,
      requestBody: requestBody,
    );
    var body = response.data;
    if(body['success'] != null && !body['success']){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

}