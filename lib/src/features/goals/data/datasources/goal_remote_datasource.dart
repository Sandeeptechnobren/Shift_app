
import '../../../../../core/constants/api_routes.dart';
import '../../../../../core/errors/error.dart';
import '../../../../../core/services/http_service_requester.dart';
import '../../domain/models/comparison/comparison_model.dart';
import '../../domain/models/goal_statistics/goal_statistics_model.dart';

abstract class GoalRemoteDatasource{
  Future<int> setGoals({required Map<String, dynamic> requestBody});
  Future<GoalStatisticsModel> fetchUserAnalytics(String month);
  Future<ComparisonModel> fetchComparison(String friendId);
}

class GoalRemoteDatasourceImpl extends GoalRemoteDatasource{

  GoalRemoteDatasourceImpl({required this.httpServiceRequester});

  final HttpServiceRequester httpServiceRequester;



  @override
  Future<int> setGoals({required Map<String, dynamic> requestBody}) async{
    final response = await httpServiceRequester.putRequest(
      endpoint: ApiRoutes.updateUserGoal,
      requestBody: requestBody,
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['data']?? '');
    }

    return body['data']?['goal']?? 0;
  }

  @override
  Future<GoalStatisticsModel> fetchUserAnalytics(String month) async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.userAnalytics(month),
    );

    var body = response.data;
    if(body['success'] != null && body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    return GoalStatisticsModel.fromJson({
      'generalAnalytics': body['data']['generalAnalytics'],
      'monthlyAnalytics': body['data']['monthlyAnalytics'],
      'loaded': true,
    });
  }

  @override
  Future<ComparisonModel> fetchComparison(String friendId) async{
    final response = await httpServiceRequester.getRequest(
      endpoint: ApiRoutes.compare(friendId),
    );

    var body = response.data;
    if(body['success'] == false){
      throw ServerException(message: body['message']?? '');
    }

    final result = {
      'userStatistics': body['data'][0],
      'friendStatistics': body['data'][1],
    };
    return ComparisonModel.fromJson(result);
  }

}