
import '../../../../../../../core/services/local_storage_service.dart';
import '../../../../../../../core/services/logger_service.dart';
import '../../../domain/packages/package_model.dart';

abstract class SubscriptionLocalDatasource{
  Future<void> persistPackages(List<PackageModel> packages);
  Future<List<PackageModel>> retrievePackages();
}

class SubscriptionLocalDatasourceImpl extends SubscriptionLocalDatasource{
  SubscriptionLocalDatasourceImpl({required this.localStorageService,});

  final LocalStorageService localStorageService;

  @override
  Future<void> persistPackages(List<PackageModel> packages) async{
    await localStorageService.write('packages', PackageModel.encode(packages));
    ZLoggerService.logOnInfo('PERSISTING SUBSCRIPTION PACKAGES');
  }

  @override
  Future<List<PackageModel>> retrievePackages() async{
    var data = await localStorageService.read('packages');
    ZLoggerService.logOnInfo('RETRIEVING SUBSCRIPTION PACKAGES');
    return PackageModel.decode(data?? '');
  }

}