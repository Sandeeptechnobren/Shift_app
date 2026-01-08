import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/services/local_storage_service.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../../shared_widgets/modals/confetti_modal_content.dart';
import '../view_models/challenge_view_model.dart';
import '../widgets/challenge_achievement_item.dart';
import '../widgets/challenge_achievement_modal_content.dart';

class ChallengeAchievementTabView extends StatefulWidget {
  const ChallengeAchievementTabView({
    super.key,
  });

  @override
  State<ChallengeAchievementTabView> createState() => _ChallengeAchievementTabViewState();
}

class _ChallengeAchievementTabViewState extends State<ChallengeAchievementTabView> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      final challengeProvider = context.read<ChallengeViewModel>();
      await challengeProvider.fetchAchievements(challengeProvider.getChallenges.isNotEmpty ? challengeProvider.getChallenges.first.id : '');

      final formattedMilestoneStep = HelperUtil.formatNumberToK(challengeProvider.achievedTargetAchievement.milestoneStep);
      final hasShownCongratulation = (await LocalStorageService().read('congratulation')) == formattedMilestoneStep;

      if(!mounted) return;
      if(challengeProvider.hasAchieveTarget && !hasShownCongratulation){
        AppDialog.popUpModal(
          context,
          modalContent: ConfettiModalContent(
            title: 'Congratulations',
            messageWidget: Text('You\'ve achieved the ${challengeProvider.achievedTargetAchievement.milestoneStep.toString().toCurrencyFormat} steps milestone').regular().fontSize(16).color(kWhiteColor60),
            buttonText: 'Awesome!',
            icon: CircleAvatar(
              maxRadius: AppThemeUtil.radius(74.5),
              backgroundColor: Colors.transparent,
              backgroundImage: AssetImage(ImageAsset.achievementBg),
              child: Text(formattedMilestoneStep).extraBold().fontSize(60).color(kPrimaryBlack).textScale(TextScaler.noScaling),
            ),
          ),
        );

        await LocalStorageService().write('congratulation', formattedMilestoneStep);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BaseView<ChallengeViewModel>(
          builder: (context, consumer, child) {
            if (consumer.getComponentLoading('achievements') && consumer.getAchievements.isEmpty) {
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.25,
                child: const Center(child: ZLoading()),
              );
            }

            return AppLoadMore(
              isFinish: true,
              onLoadMore: () async{},
              children: [
                const VSpace(height: 32.0),
                GridView.builder(
                  padding: EdgeInsets.only(
                    bottom: AppThemeUtil.height(8),
                  ),
                  shrinkWrap: true,
                  primary: false,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: AppThemeUtil.width(16.0),
                    mainAxisSpacing: AppThemeUtil.height(16.0),
                  ),
                  itemCount: consumer.getAchievements.length,
                  itemBuilder: (context, index) {
                    final achievement = consumer.getAchievements[index];
                    return InkWell(
                      onTap: (){
                        AppDialog.popUpModal(
                          context,
                          modalContent: ChallengeAchievementModalContent(
                            achievement: achievement,
                          ),
                        );
                      },
                      child: ChallengeAchievementItem(
                        achievement: achievement,
                      ),
                    );
                  },
                ),
                const VSpace(height: 64.0),
              ],
            );
          },
        ).expanded(),
      ],
    ).paddingSymmetric(horizontal: kWidthPadding);
  }
}
