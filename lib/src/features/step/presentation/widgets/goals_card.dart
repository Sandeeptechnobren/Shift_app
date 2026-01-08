import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/src/shared_widgets/common/WCounter.dart';
import 'package:fitness/src/shared_widgets/common/app_circular_progress.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view2.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';
import '../view_models/steps_view_model.dart';

class GoalsCard extends StatelessWidget {
  GoalsCard({super.key});

  final percentageNotifier = ValueNotifier<double>(0);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF293948),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
      ),
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        padding: EdgeInsets.all(AppThemeUtil.radius(20.0)),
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
        child: BaseView2<StepsViewModel, UserViewModel>(
          builder: (context, stepsConsumer, userConsumer, child) {
            final stepGoal = userConsumer.getUser.goal;
            percentageNotifier.value = (stepGoal == 0? 0 : (stepsConsumer.getStepCount / stepGoal) *100).toDouble();
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AppCircularProgress(
                      valueNotifier: percentageNotifier,
                    ),
                    [kPedestrianUnknown, kPedestrianStopped].contains(stepsConsumer.getStepChangedStatus) ?
                    ZSvgIcon(
                      SvgAsset.man,
                      size: AppThemeUtil.radius(38),
                    )
                    :
                    Image.asset(
                      AnimationAsset.walking,
                      width: AppThemeUtil.radius(100),
                      height: AppThemeUtil.radius(100),
                      fit: BoxFit.cover,
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: kWhiteColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: AppThemeUtil.height(8),
                            horizontal: AppThemeUtil.width(12),
                          ),
                          child: Row(
                            children: [
                              ZSvgIcon(
                                SvgAsset.running2,
                                size: AppThemeUtil.radius(20.0),
                                color: kYellowColor,
                              ),
                              const HSpace(width: 8),
                              Text(userConsumer.getUser.goal.toString().toCurrencyFormat).bold().color(kWhiteColor.withOpacity(0.7)).fontSize(14),
                            ],
                          ),
                        ),
                        const HSpace(width: 8),
                        Container(
                          decoration: const BoxDecoration(
                            color: kGreenColor,
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.only(
                            left:AppThemeUtil.width(10),
                            right:AppThemeUtil.width(6),
                            top:AppThemeUtil.height(8),
                            bottom:AppThemeUtil.height(8),
                          ),
                          child: ZSvgIcon(
                            SvgAsset.altArrowRight,
                            size: AppThemeUtil.radius(21.0),
                          ),
                        ),
                      ],
                    ),
                    const VSpace(height: 36.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        WCounter(
                          begin: stepsConsumer.getStartCounter.toDouble(),
                          end: stepsConsumer.getStepCount.toDouble(),
                          separator: ',',
                          style: kBoldFontStyle.copyWith(
                            fontSize: AppThemeUtil.fontSize(32),
                            color: kWhiteColor,
                          ),
                          onEnd: (value) async{
                            await Future.delayed(Duration.zero);
                            if(context.mounted){
                              context.read<StepsViewModel>().setStartStepCounter = stepsConsumer.getStepCount;
                            }
                          },
                        ),
                        const Text('STEPS TODAY').regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.5)).textScale(TextScaler.noScaling),
                      ],
                    )
                  ],
                ).flexible(),
              ],
            );
          }
        ),
      ).onPressed(() {
        AppNavigator.pushNamed(context, AppRoute.goalsScreen);
      }),
    );
  }
}
