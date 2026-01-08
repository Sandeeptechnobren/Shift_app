
import '../../../../../../core/constants/api_routes.dart';
import '../../../../../../core/errors/error.dart';
import '../../../../../../core/services/http_service_requester.dart';

abstract class StepRemoteDatasource{
  Future<void> syncSteps({required int steps, required String source, required String date});
  Future<int> getDailyStep();
}

class StepRemoteDatasourceImpl extends StepRemoteDatasource{

  StepRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;



  @override
  Future<void> syncSteps({required int steps, required String source, required String date}) async{
    final response = await httpServiceRequester.postRequest(
      endpoint: ApiRoutes.synSteps,
      requestBody: {
        'steps': steps,
        'source': source,
        'date': date
      },
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }
  }

  @override
  Future<int> getDailyStep() async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.getDailySteps,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return body['data']['dailySteps'];
  }

}