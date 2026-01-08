
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/challenges/presentation/screens/level_screen.dart';
import 'package:fitness/src/features/challenges/presentation/screens/rule_screen.dart';
import 'package:fitness/src/features/space/presentation/view_models/subscription_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/view_models/base_view2.dart';
import '../../../../shared_widgets/base/nav_header.dart';
import '../../../../shared_widgets/buttons/app_gradient_button.dart';
import '../../../../shared_widgets/buttons/subscription_button.dart';
import '../view_models/challenge_view_model.dart';
import 'challenge_chart_screen.dart';
import 'intro_screen.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  final _controller = PageController(initialPage: 0);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      final challengeProvider = context.read<ChallengeViewModel>();
      await challengeProvider.fetchChallenges();
      await challengeProvider.retrieveSessionActivities();
    });
    super.initState();
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      child: BaseView2<ChallengeViewModel, UserViewModel>(
          builder: (context, challengeConsumer, userConsumer, child){
          return Column(
            children: [
              NavHeader(
                title: (userConsumer.getUser.joinedChallenge && challengeConsumer.getChallenges.isNotEmpty) ? challengeConsumer.getChallenges.first.title :'Challenges',
              ),

              Builder(
                builder: (context){
                  if(userConsumer.getUser.joinedChallenge) return const ChallengeChartScreen();

                  if(challengeConsumer.getComponentLoading('challenges') && challengeConsumer.getChallenges.isEmpty){
                    return const Center(child: ZLoading());
                  }

                  if(challengeConsumer.isComponentErrorType('challenges')){
                    return Center(
                      child: Text(challengeConsumer.componentErrorType?['error']?? '').bold().fontSize(16).color(kWhiteColor).alignText(TextAlign.center),
                    ).paddingSymmetric(horizontal: kWidthPadding);
                  }

                  if(challengeConsumer.getChallenges.isEmpty) return const SizedBox.shrink();

                  if(!challengeConsumer.hasParticipated){
                    return const IntroScreen();
                  }

                  return PageView(
                    controller: _controller,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: onPageChanged,
                    children: const [
                      LevelScreen(),
                      RuleScreen(),
                    ],
                  );
                },
              ).expanded(),

              BaseView<SubscriptionViewModel>(
                builder: (context, subscriptionConsumer, child){
                  if(userConsumer.getUser.joinedChallenge) return const SizedBox.shrink();

                  if(!userConsumer.getUser.hasActiveSubscription){
                    return const SizedBox.shrink();
                    //   SubscriptionButton(
                    //   package: subscriptionConsumer.getFirstPackage,
                    // ).paddingOnly(left: kWidthPadding, right: kWidthPadding, bottom: 10);
                  }

                  if(!challengeConsumer.hasParticipated && (challengeConsumer.getChallenges.isNotEmpty && !challengeConsumer.getChallenges.first.locked)){
                    return AppGradientButton(
                      onPressed: (){
                        context.read<ChallengeViewModel>().setParticipate = true;
                      },
                      text: 'Start',
                      minWidth: double.infinity,
                    ).paddingOnly(left: kWidthPadding, right: kWidthPadding, bottom: 10);
                  }

                  if(challengeConsumer.hasParticipated && (challengeConsumer.getChallenges.isNotEmpty && !challengeConsumer.getChallenges.first.locked)){
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppPrimaryButton(
                          onPressed: (){
                            if(_currentIndex == 1){
                              _controller.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.linear);
                              return;
                            }
                            context.read<ChallengeViewModel>().setParticipate = false;
                          },
                          text: 'Back',
                          minWidth: 100,
                          color: Colors.transparent,
                          textColor: kGreenColor,
                        ),
                        const HSpace(width: 16),
                        AppGradientButton(
                          onPressed: () async{
                            if(challengeConsumer.getSelectedLevel.isEmpty){
                              AppDialog.showWarningAlert(context, 'Select challenge level');
                              return;
                            }

                            if(_currentIndex == 1){
                              await context.read<ChallengeViewModel>().joinChallenge(
                                context,
                                requestBody: {
                                  "challengeLevelId": challengeConsumer.getSelectedLevel,
                                }
                              );
                              return;
                            }
                            _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.linear);
                          },
                          text: 'Next',
                        ).flexible(),
                      ],
                    ).paddingOnly(left: kWidthPadding, right: kWidthPadding, bottom: 10);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          );
        }
      ),
    );
  }

  int _currentIndex = 0;
  void onPageChanged(int index) => _currentIndex = index;
}
