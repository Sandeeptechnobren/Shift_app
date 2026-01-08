
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view2.dart';
import '../../../../shared_widgets/buttons/app_icon_text_button.dart';
import '../../../../shared_widgets/common/WCounter.dart';
import '../../../../shared_widgets/common/linear_percent_indicator.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../step/presentation/view_models/steps_view_model.dart';
import '../view_models/challenge_view_model.dart';
import '../widgets/challenge_session_item.dart';

class ChallengeTimerScreen extends StatefulWidget {
  const ChallengeTimerScreen({super.key});

  @override
  State<ChallengeTimerScreen> createState() => _ChallengeTimerScreenState();
}

class _ChallengeTimerScreenState extends State<ChallengeTimerScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView2<StepsViewModel, ChallengeViewModel>(
        builder: (context, stepsConsumer, challengeConsumer, child) {
        final percent = challengeConsumer.getUserChallenge.dailySteps > challengeConsumer.getUserChallenge.dailyCap ? 1 : challengeConsumer.getUserChallenge.dailyCap <= 0 ? 0 :(challengeConsumer.getUserChallenge.dailySteps/challengeConsumer.getUserChallenge.dailyCap);

        return AppScreenScaffold(
          backgroundColor: kYellowColor,
          appBarBackgroundColor: kYellowColor,
          backIconBackgroundColor: kBlackColor,
          backIconColor: kWhiteColor,
          hasBottomBorder: false,
          titleWidget: const Text(
            'Back',
          ).bold().fontSize(20.0).color(kBlackColor).letterSpacing(-1.1).overflowText(TextOverflow.ellipsis)
              .paddingOnly(
            left: 12.0,
            top: 0.0,
          ).flexible(),
          // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          // floatingActionButton: SizedBox(
          //   width: AppThemeUtil.radius(115),
          //   height: AppThemeUtil.radius(53),
          //   child: FloatingActionButton(
          //     elevation: 0,
          //     splashColor: Colors.transparent,
          //     onPressed: null,
          //     backgroundColor: kBlackColor,
          //     shape: const CircleBorder(),
          //     child: AppIconTextButton(
          //       mainAxisSize: MainAxisSize.min,
          //       onPressed: () async{
          //         await context.read<ChallengeViewModel>().stopAndStopSession(
          //           context,
          //           userChallengeId: challengeConsumer.getUserChallenge.userChallengeId,
          //           requestBody: {
          //             "sessionInProgress": !challengeConsumer.getUserChallenge.sessionInProgress,
          //           },
          //         );
          //       },
          //       minWidth: 115,
          //       text: challengeConsumer.getUserChallenge.sessionInProgress? 'STOP' : 'START',
          //       icon: Icon(
          //         challengeConsumer.getUserChallenge.sessionInProgress? Icons.stop_rounded : Icons.play_arrow,
          //         size: AppThemeUtil.radius(28),
          //         color: challengeConsumer.getUserChallenge.sessionInProgress? kError700 : kWhiteColor,
          //       ),
          //       color: kBlackColor,
          //       borderColor: kBlackColor,
          //       textStyle: kExtraBoldFontStyle.copyWith(
          //         fontSize: AppThemeUtil.fontSize(18),
          //         color: kWhiteColor,
          //       ),
          //       textScaler: TextScaler.noScaling,
          //     ),
          //   ),
          // ),
          
          child: Column(
            children: [
              const Spacer(flex: 1,),
              SizedBox(
                width: AppThemeUtil.radius(80),
                height: AppThemeUtil.height(80),
                child: [kPedestrianUnknown, kPedestrianStopped].contains(stepsConsumer.getStepChangedStatus) ?
                ZSvgIcon(
                  SvgAsset.man,
                  size: AppThemeUtil.radius(32),
                  color: kBlackColor,
                ).paddingAll(24)
                    :
                Image.asset(
                  AnimationAsset.walking,
                  width: AppThemeUtil.radius(100),
                  height: AppThemeUtil.radius(100),
                  fit: BoxFit.cover,
                  color: kBlackColor,
                ),
              ),
              WCounter(
                begin: challengeConsumer.getUserChallenge.dailySteps.toDouble(),
                end: challengeConsumer.getUserChallenge.dailySteps.toDouble(),
                separator: ',',
                style: kExtraBoldFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(110),
                  color: kBlackColor,
                ),
                onEnd: (value) async{},
              ),
              const Text('STEPS').regular().fontSize(24.0).color(kBlackColor).textScale(TextScaler.noScaling),
              const Spacer(flex: 1,),
              LinearPercentIndicator(
                lineHeight: AppThemeUtil.height(20),
                barRadius: Radius.circular(AppThemeUtil.radius(100)),
                percent: percent.toDouble(),
                progressColor: kBlackColor,
                backgroundColor: kBlackColor20,
              ).paddingOnly(left: 10, right: 10),
              const VSpace(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Your goal is ${challengeConsumer.getUserChallenge.dailyCap.toString().toCurrencyFormat} Steps').bold().fontSize(16.0).color(kBlackColor).textScale(TextScaler.noScaling),
                ],
              ).paddingSymmetric(horizontal: 20),

              const Spacer(flex: 1,),
              // SizedBox(
              //   height: AppThemeUtil.radius(100),
              //   child: ListView.builder(
              //     primary: false,
              //     shrinkWrap: true,
              //     scrollDirection: Axis.horizontal,
              //     itemCount: challengeConsumer.getUserChallenge.challengeSessions.length,
              //     itemBuilder: (context, index){
              //       final session = challengeConsumer.getUserChallenge.challengeSessions[index];
              //       return ChallengeSessionItem(
              //         session: session,
              //       ).paddingOnly(left: index == 0? 20 : 8, right: index == (challengeConsumer.getUserChallenge.challengeSessions.length-1) ? 20 : 0);
              //     },
              //   ),
              // ),
              // const Spacer(flex: 7,),
            ],
          ),
        );
      }
    );
  }
}
