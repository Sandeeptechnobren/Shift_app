import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/goals/presentation/view_models/goal_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/error_response_message.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:fitness/src/shared_widgets/modals/question_modal_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/app_list_tile.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../widgets/statistic_item.dart';
import '../widgets/winner_card.dart';


class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key, required this.param,});
  final Map<String, dynamic> param;

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      await context.read<GoalViewModel>().fetchComparison(widget.param['friendId']);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Statistics',
      child: BaseView<GoalViewModel>(
        builder: (context, goalConsumer, child){
          if(goalConsumer.getComponentLoading('comparison')){
            return const Center(
              child: ZLoading(),
            );
          }
          if(goalConsumer.isComponentErrorType('comparison')){
            return Center(child: ErrorResponseMessage(message: goalConsumer.componentErrorType?['error']?? ''));
          }
          final userStatistics = goalConsumer.getComparison.userStatistics;
          final friendStatistics = goalConsumer.getComparison.friendStatistics;
          return SingleChildScrollView(
            child: Column(
              children: [
                const VSpace(height: 20),
                WinnerCard(
                  comparison: goalConsumer.getComparison,
                ),
                const VSpace(height: 32),
                StatisticItem(
                  leftText: userStatistics.dailySteps.toString().toCurrencyFormat,
                  centerText: 'Steps today',
                  rightText: friendStatistics.dailySteps.toString().toCurrencyFormat,
                  greaterThanRight: userStatistics.dailySteps > friendStatistics.dailySteps,
                ),
                const VSpace(height: 8),
                StatisticItem(
                  leftText: userStatistics.yesterdaySteps.toString().toCurrencyFormat,
                  centerText: 'Steps yesterday',
                  rightText: friendStatistics.yesterdaySteps.toString().toCurrencyFormat,
                  greaterThanRight: userStatistics.yesterdaySteps > friendStatistics.yesterdaySteps,
                ),
                const VSpace(height: 8),
                StatisticItem(
                  leftText: userStatistics.averageStepsSevenDaysAgo.toString().toCurrencyFormat,
                  centerText: 'Last 7 days avg',
                  rightText: friendStatistics.averageStepsSevenDaysAgo.toString().toCurrencyFormat,
                  greaterThanRight: userStatistics.averageStepsSevenDaysAgo > friendStatistics.averageStepsSevenDaysAgo,
                ),
                const VSpace(height: 8),
                StatisticItem(
                  leftText: userStatistics.bestDaySteps.toString().toCurrencyFormat,
                  centerText: 'Best day',
                  rightText: friendStatistics.bestDaySteps.toString().toCurrencyFormat,
                  greaterThanRight: userStatistics.bestDaySteps > friendStatistics.bestDaySteps,
                ),
                const VSpace(height: 8),
                StatisticItem(
                  leftText: userStatistics.bestWeekSteps.toString().toCurrencyFormat,
                  centerText: 'Best week',
                  rightText: friendStatistics.bestWeekSteps.toString().toCurrencyFormat,
                  greaterThanRight: userStatistics.bestWeekSteps > friendStatistics.bestWeekSteps,
                ),
                const VSpace(height: 8),
                StatisticItem(
                  leftText: userStatistics.daysWon.toString(),
                  centerText: 'Days won',
                  rightText: friendStatistics.daysWon.toString(),
                  greaterThanRight: userStatistics.daysWon > friendStatistics.daysWon,
                ),
                const VSpace(height: 32),
                if((widget.param['remove'] ?? true))Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(AppThemeUtil.radius(12)),
                  decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
                  child: AppListTile(
                    leading: CircleAvatar(
                      maxRadius: AppThemeUtil.radius(20),
                      backgroundColor: kWhiteColor5,
                      child: ZSvgIcon(
                        SvgAsset.userMinus,
                        size: AppThemeUtil.radius(20),
                        color: kError500,
                      ),
                    ),
                    title: const Text('Remove').regular().fontSize(14).color(kError500),
                    trailing: ZSvgIcon(
                      SvgAsset.altArrowRight,
                      size: AppThemeUtil.radius(20),
                      color: kError500,
                    ),
                  ),
                ).onPressed(() async {
                  AppDialog.popUpModal(
                    context,
                    modalContent: QuestionModalContent(
                      title: 'Remove Friend',
                      questionText: 'Do you want to remove ${friendStatistics.user.username}?',
                      onYesPressed: () async{
                        await context.read<UserViewModel>().removeFriend(
                          context,
                          friendStatistics.user,
                        );
                      },
                    ),
                  );
                }),
                const VSpace(height: 20),
              ],
            ).paddingSymmetric(horizontal: kWidthPadding),
          );
        },
      ),
    );
  }
}
