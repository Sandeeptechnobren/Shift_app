import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/shared_widgets/common/linear_percent_indicator.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view2.dart';
import '../../../../shared_widgets/common/WCounter.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../step/presentation/view_models/steps_view_model.dart';

class ChallengeGoalCard extends StatelessWidget {
  const ChallengeGoalCard({super.key});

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
        child: BaseView2<StepsViewModel, ChallengeViewModel>(
            builder: (context, stepsConsumer, challengeConsumer, child) {
              final percent = challengeConsumer.getUserChallenge.totalSteps > challengeConsumer.getUserChallenge.stepsLeft ? 1 : challengeConsumer.getUserChallenge.stepsLeft <= 0 ? 0 :(challengeConsumer.getUserChallenge.totalSteps/challengeConsumer.getUserChallenge.stepsLeft);
              return Column(
              children: [
                const VSpace(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: AppThemeUtil.radius(80),
                      height: AppThemeUtil.height(80),
                      child: [kPedestrianUnknown, kPedestrianStopped].contains(stepsConsumer.getStepChangedStatus)?
                      ZSvgIcon(
                        SvgAsset.man,
                        size: AppThemeUtil.radius(38),
                      ).paddingAll(24)
                          :
                      Image.asset(
                        AnimationAsset.walking,
                        width: AppThemeUtil.radius(100),
                        height: AppThemeUtil.radius(100),
                        fit: BoxFit.cover,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        WCounter(
                          begin: challengeConsumer.getUserChallenge.stepsLeft.toDouble(),
                          end: challengeConsumer.getUserChallenge.stepsLeft.toDouble(),
                          separator: ',',
                          style: kExtraBoldFontStyle.copyWith(
                            fontSize: AppThemeUtil.fontSize(32),
                            color: kWhiteColor,
                          ),
                          onEnd: (value) async{},
                        ),
                        const Text('STEPS LEFT').regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.5)).textScale(TextScaler.noScaling),
                      ],
                    ),
                  ],
                ).paddingSymmetric(horizontal: 20),
                const VSpace(height: 20),
                LinearPercentIndicator(
                  lineHeight: AppThemeUtil.height(20),
                  barRadius: Radius.circular(AppThemeUtil.radius(100)),
                  percent: percent.toDouble(),
                  progressColor: kGreenColor,
                  backgroundColor: kBarColor,
                  trailing: ZSvgIcon(
                    SvgAsset.flag2,
                    size: AppThemeUtil.radius(16),
                    color: kGreenColor,
                  ),
                ).paddingOnly(left: 10, right: 20),
                const VSpace(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('TOTAL STEPS').regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.5)).textScale(TextScaler.noScaling),

                    Text(challengeConsumer.getUserChallenge.totalSteps.toString().toCurrencyFormat).regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.5)).textScale(TextScaler.noScaling),
                  ],
                ).paddingSymmetric(horizontal: 20),
                const VSpace(height: 20),
              ],
            );
          }
        ),
      ),
    );
  }
}
