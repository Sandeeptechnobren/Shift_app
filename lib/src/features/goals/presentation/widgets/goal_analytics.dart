import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/goals/presentation/view_models/goal_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_icon_text_button.dart';
import 'package:fitness/src/shared_widgets/common/error_response_message.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/app_theme_util.dart';
import 'set_goals_modal_content.dart';
import 'goal_analytic_item.dart';


class GoalAnalytics extends StatelessWidget {
  const GoalAnalytics({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF293948),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
      ),
      child: Container(
        padding: EdgeInsets.all(AppThemeUtil.radius(20)),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          gradient: const LinearGradient(
            begin: Alignment(0.00, -1.00),
            end: Alignment(0, 1),
            colors: [Color(0x1E00CBA0), Color(0x00233849)],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
          ),
        ),
        child: BaseView<GoalViewModel>(
          builder: (context, goalConsumer, child) {
            if(goalConsumer.getComponentLoading('analytics') && !goalConsumer.getStatistics.loaded){
              return SizedBox(
                  height: MediaQuery.of(context).size.height * 0.26,
                  child: const Center(
                    child: ZLoading(),
                  )
              );
            }

            if(goalConsumer.isComponentErrorType('analytics')){
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.425,
                child: ErrorResponseMessage(
                  message: goalConsumer.componentErrorType?['error']?? '',
                  onRetry: () async => await context.read<GoalViewModel>().fetchUserAnalytics(DateTime.now().format('MMMM')),
                ),
              );
            }

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Analytics').bold().fontSize(20).color(kWhiteColor),
                    AppIconTextButton(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      onPressed: (){
                        AppDialog.popUpModal(
                          context,
                          modalContent: const SetGoalsModalContent(),
                        );
                      },
                      text: 'Set Goal',
                      imageIconName: SvgAsset.altArrowRight,
                      height: 37,
                      minWidth: 90,
                      isIconRight: true,
                      color: kGreenColor,
                      fontSize: 14.0,
                      textColor: kPrimaryBlack,
                      borderColor: Colors.transparent,
                      iconPaddingFromText: 8,
                    ),
                  ],
                ),
                const VSpace(height: 16),
                GoalAnalyticItem(
                  text: 'Best Day',
                  stepCount: goalConsumer.getStatistics.generalAnalytics.bestDaySteps,
                ),
                const VSpace(height: 8),
                GoalAnalyticItem(
                  text: 'Best Week',
                  stepCount: goalConsumer.getStatistics.generalAnalytics.bestWeekSteps,
                ),
                const VSpace(height: 8),
                GoalAnalyticItem(
                  text: 'Daily Goal',
                  stepCount: goalConsumer.getStatistics.generalAnalytics.dailyGoal,
                ),
              ],
            );
          }
        ),
      ),
    );
  }
}
