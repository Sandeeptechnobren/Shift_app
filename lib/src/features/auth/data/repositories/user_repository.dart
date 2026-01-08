
import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/models/age_range/age_range_model.dart';
import '../../domain/models/country/country_model.dart';
import '../../domain/models/gender/gender_model.dart';
import '../../domain/models/user/user_model.dart';
import '../datasources/user_local_datasource.dart';
import '../datasources/user_remote_datasource.dart';

abstract class UserRepository{
  Future<Either<Failure, UserModel>> signup({required Map<String, dynamic> requestBody});
  Future<Either<Failure, UserModel>> login({required Map<String, dynamic> requestBody});
  Future<Either<Failure, bool>> verifyUsername({ required String username });
  Future<Either<Failure, List<GenderModel>>> fetchGenders();
  Future<Either<Failure, List<AgeRangeModel>>> fetchAgeRanges();
  Future<Either<Failure, List<CountryModel>>> fetchCountries();
  Future<Either<Failure, String>> fetchReferralLink();
  Future<Either<Failure, bool>> makeFriend(String referralCode);
  Future<Either<Failure, bool>> removeFriend(String friendId);
  Future<Either<Failure, UserModel>> updateUser({required Map<String, dynamic> requestBody});
  Future<Either<Failure, UserModel>> updateProfilePhoto({required Map<String, dynamic> requestBody});
  Future<Either<Failure, String>> forgotPassword({required Map<String, dynamic> requestBody});
  Future<Either<Failure, bool>> resetPassword({ required Map<String, dynamic> requestBody });
  Future<Either<Failure, String>> signUpOTP({required Map<String, dynamic> requestBody});

  /// LOCAL DB
  Future<Either<Failure, UserModel>> retrieveUser();
  Future<Either<Failure, bool>> persistUser(UserModel user);
  Future<bool> isLoggedIn();
}


class UserRepositoryImpl extends UserRepository{
  UserRepositoryImpl({
    required this.userRemoteDatasource,
    required this.userLocalDatasource,
  });

  final UserRemoteDatasource userRemoteDatasource;
  final UserLocalDatasource userLocalDatasource;



  @override
  Future<Either<Failure, UserModel>> signup({required Map<String, dynamic> requestBody}) async{
    try{
      final response = await userRemoteDatasource.signup(requestBody: requestBody);
      return Right(response);
    }catch(e, s){
      CrashService.setCrashKey('signUp', 'Signing up');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, String>> signUpOTP({required Map<String, dynamic> requestBody}) async{
    try {
      final response = await userRemoteDatasource.signUpOTP(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('verify', 'Verifying email');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, UserModel>> login({required Map<String, dynamic> requestBody}) async{
    try{
      final response = await userRemoteDatasource.login(requestBody: requestBody);
      return Right(response);
    }catch(e, s){
      CrashService.setCrashKey('login', 'logging user in');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<bool> isLoggedIn() async => await userLocalDatasource.isLoggedIn();

  @override
  Future<Either<Failure, UserModel>> retrieveUser() async{
    try {
      final response = await userLocalDatasource.retrieveUser();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving user from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistUser(UserModel user) async{
    try {
      await userLocalDatasource.persistUser(user);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting user to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyUsername({required String username}) async{
    try {
      final response = await userRemoteDatasource.verifyUsername(username: username);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('verify', 'Verifying username');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<AgeRangeModel>>> fetchAgeRanges() async{
    try {
      final response = await userRemoteDatasource.fetchAgeRanges();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('ageRanges', 'Fetching age ranges');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<GenderModel>>> fetchGenders() async{
    try {
      final response = await userRemoteDatasource.fetchGenders();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('genders', 'Fetching genders');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, String>> fetchReferralLink() async{
    try {
      final response = await userRemoteDatasource.fetchReferralLink();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('referral', 'Fetching referral link');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> makeFriend(String referralCode) async{
    try {
      final response = await userRemoteDatasource.makeFriend(referralCode);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('referral', 'Making referrer a friend');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> removeFriend(String friendId) async{
    try {
      final response = await userRemoteDatasource.removeFriend(friendId);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('referral', 'Making referrer a friend');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUser({required Map<String, dynamic> requestBody}) async{
    try {
      final response = await userRemoteDatasource.updateUser(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('update', 'Updating user info');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateProfilePhoto({required Map<String, dynamic> requestBody}) async{
    try {
      final response = await userRemoteDatasource.updateProfilePhoto(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('update', 'Updating user profile photo');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<CountryModel>>> fetchCountries() async{
    try {
      final response = await userRemoteDatasource.fetchCountries();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('countries', 'Fetching countries');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, String>> forgotPassword({ required Map<String, dynamic> requestBody }) async{
    try {
      final response = await userRemoteDatasource.forgotPassword(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> resetPassword({ required Map<String, dynamic> requestBody }) async{
    try {
      final response = await userRemoteDatasource.resetPassword(requestBody: requestBody);
      return Right(response);
    } catch (e, s) {
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }
}