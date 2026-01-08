
import 'dart:async';


import '../../../../../../core/constants/api_routes.dart';
import '../../../../../../core/errors/error.dart';
import '../../../../../../core/services/http_service_requester.dart';
import '../../../domain/packages/package_model.dart';

abstract class SubscriptionRemoteDatasource{
  Future<List<PackageModel>> fetchPackages();
  Future<bool> unsubscribe({required String subscriptionId});
}

class SubscriptionRemoteDatasourceImpl extends SubscriptionRemoteDatasource{

  SubscriptionRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;



  @override
  Future<List<PackageModel>> fetchPackages() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getSubscriptionPackages,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return PackageList.fromJson(body['data'] ?? []).list;
  }

  @override
  Future<bool> unsubscribe({required String subscriptionId}) async{
    final response = await httpServiceRequester.putRequest(
      endpoint: ApiRoutes.unSubscribe(subscriptionId),
      requestBody: {}
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return true;
  }

}