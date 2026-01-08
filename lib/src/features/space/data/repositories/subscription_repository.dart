
import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/services/crash_service.dart';
import '../../domain/packages/package_model.dart';
import '../datasources/local/subscription_local_datasource.dart';
import '../datasources/remote/subscriptions_remote_datasource.dart';

abstract class SubscriptionRepository{
  Future<Either<Failure, List<PackageModel>>> fetchPackages();
  Future<Either<Failure, bool>> unsubscribe({required String subscriptionId});

  /// LOCAL DB
  Future<Either<Failure, bool>> persistPackages(List<PackageModel> packages);
  Future<Either<Failure, List<PackageModel>>> retrievePackages();
}


class SubscriptionRepositoryImpl extends SubscriptionRepository{
  SubscriptionRepositoryImpl({
    required this.subscriptionLocalDatasource,
    required this.subscriptionRemoteDatasource,
  });

  final SubscriptionLocalDatasource subscriptionLocalDatasource;
  final SubscriptionRemoteDatasource subscriptionRemoteDatasource;


  @override
  Future<Either<Failure, List<PackageModel>>> fetchPackages() async{
    try {
      final response = await subscriptionRemoteDatasource.fetchPackages();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('subscriptions', 'Fetching packages');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> persistPackages(List<PackageModel> packages) async{
    try {
      await subscriptionLocalDatasource.persistPackages(packages);
      return const Right(true);
    } catch (e, s) {
      CrashService.setCrashKey('persist', 'Persisting subscription packages to local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, List<PackageModel>>> retrievePackages() async{
    try {
      final response = await subscriptionLocalDatasource.retrievePackages();
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('retrieve', 'Retrieving subscription packages from local');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }

  @override
  Future<Either<Failure, bool>> unsubscribe({required String subscriptionId}) async{
    try {
      final response = await subscriptionRemoteDatasource.unsubscribe(subscriptionId: subscriptionId);
      return Right(response);
    } catch (e, s) {
      CrashService.setCrashKey('subscriptions', 'Unsubscribing subscription');
      return Left(FailureToMessage.returnLeftError(e, s));
    }
  }
}