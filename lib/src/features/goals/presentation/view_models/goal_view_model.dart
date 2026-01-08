
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/goals/domain/models/comparison/comparison_model.dart';
import 'package:fitness/src/shared_widgets/modals/success_modal_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/view_models/base_view_model.dart';
import '../../../../shared_widgets/modals/error_modal_content.dart';
import '../../data/repositories/goal_repository.dart';
import '../../domain/models/goal_statistics/goal_statistics_model.dart';

class GoalViewModel extends BaseViewModel{
  final _goalRepository = sl.get<GoalRepository>();

  GoalStatisticsModel _statistics = GoalStatisticsModel.initial();
  GoalStatisticsModel get getStatistics => _statistics;
  set setGoalStatistics(GoalStatisticsModel data){
    _statistics = data;
    notifyListeners();
    _persistStatistics();
  }

  /// SET GOAL
  Future<void> setGoals(BuildContext context, {required Map<String, dynamic> requestBody}) async{
    AppDialog.loadingDialog(context);

    final result = await _goalRepository.setGoals(requestBody: requestBody);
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
    }, (right){
      final userProvider = context.read<UserViewModel>();
      userProvider.setUser = userProvider.getUser.copyWith(goal: right);

      AppDialog.popUpModal(
        context,
        modalContent: SuccessModalContent(
          title: 'New goal has been set',
          message: 'Try your best to accomplish this goal every single day.',
          onButtonPressed: (){
            AppNavigator.of(context)..pop()..pop();
          },
        ),
      );
    });
  }

  int getTotalWeeklyTotalSteps([int index = 0]){
    if(getStatistics.monthlyAnalytics.isEmpty) return 0;
    return getStatistics.monthlyAnalytics[index].fold(0, (sum, obj) => sum + int.parse((obj['steps']?? '0').toString()));
  }

  Future<void> fetchUserAnalytics(String month) async{
    setComponentErrorType = null;
    setLoading(true, component: 'analytics');

    final result = await _goalRepository.fetchUserAnalytics(month);

    result.fold((failure){
      setComponentErrorType = {
        'error': FailureToMessage.mapFailureToMessage(failure),
        'component': 'analytics',
      };
      setLoading(false, component: 'analytics');
    }, (model){
      setLoading(false, component: 'analytics', notify: false);
      setGoalStatistics = model;
    });
  }

  /// FETCH FRIEND COMPARISON
  ComparisonModel _comparison = ComparisonModel.initial();
  ComparisonModel get getComparison => _comparison;
  set setComparison(ComparisonModel data){
    _comparison = data;
  }

  Future<void> fetchComparison(String friendId) async{
    setComponentErrorType = null;
    setLoading(true, component: 'comparison');

    final result = await _goalRepository.fetchComparison(friendId);

    result.fold((failure){
      setComponentErrorType = {
        'error': FailureToMessage.mapFailureToMessage(failure),
        'component': 'comparison',
      };
      setLoading(false, component: 'comparison');
    }, (comparison){
      setComparison = comparison;
      setLoading(false, component: 'comparison');
    });
  }


  Future<void> _retrieveStatistics() async{
    final result = await _goalRepository.retrieveStatistics();
    result.fold((l) => null, (model) => _statistics = model);
  }

  Future<void> _persistStatistics() async{
    final _ = await _goalRepository.persistStatistics(_statistics);
  }


  initState() async{
    await _retrieveStatistics();
  }


}