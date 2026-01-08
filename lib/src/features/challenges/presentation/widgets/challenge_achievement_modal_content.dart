
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../domain/achievements/achievement_model.dart';

class ChallengeAchievementModalContent extends StatelessWidget {
  const ChallengeAchievementModalContent({
    super.key,
    required this.achievement,
  });

  final AchievementModel achievement;


  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: 'Achievements',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const VSpace(height: 20),
          Stack(
            children: [
              CircleAvatar(
                maxRadius: AppThemeUtil.radius(99.5),
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage(!achievement.achievedMilestone ? ImageAsset.achievementLockBg : ImageAsset.achievementBg),
                child: Text(HelperUtil.formatNumberToK(achievement.milestoneStep)).extraBold().fontSize(70).color(!achievement.achievedMilestone? kWhiteColor10 : kPrimaryBlack).textScale(TextScaler.noScaling),
              ),
              if(achievement.isRewardable) CircleAvatar(
                maxRadius: AppThemeUtil.radius(23.5),
                backgroundColor: const Color(0xFF233849),
                child: CircleAvatar(
                  maxRadius: AppThemeUtil.radius(19),
                  backgroundColor: const Color(0xFF394854),
                  child: ZSvgIcon(
                    SvgAsset.crown,
                    size: AppThemeUtil.radius(18),
                    color: kYellowColor,
                  ),
                ),
              ).position(left: 0, right: 0, bottom: 0),
            ],
          ),
          if(achievement.achievedMilestone) ...[
            const VSpace(height: 20),
            const Text('Completed').extraBold().fontSize(32).color(kYellowColor),
          ],
          const VSpace(height: 20),
          Text('You\'ll have to walk ${HelperUtil.formatWithCommas(achievement.milestoneStep)} steps to achieve this goal.').regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),

          if(achievement.isRewardable) ...[
            const VSpace(height: 20),
            Container(
              clipBehavior: Clip.antiAlias,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color(0xFF394854).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(24))
              ),
              padding: EdgeInsets.symmetric(
                  vertical: AppThemeUtil.height(24)
              ),
              child: Column(
                children: [
                  NetworkImageView(
                    imageUrl: achievement.rewardImageUrl ?? '',
                    height: AppThemeUtil.height(118),
                    width: AppThemeUtil.width(194),
                    radius: 12,
                  ),
                  const VSpace(height: 10),
                  const Text('Special Reward').extraBold().fontSize(32).color(kWhiteColor60)
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }
}
