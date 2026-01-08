import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../domain/achievements/achievement_model.dart';

class ChallengeAchievementItem extends StatelessWidget {
  const ChallengeAchievementItem({super.key, required this.achievement,});

  final AchievementModel achievement;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          maxRadius: AppThemeUtil.radius(54),
          backgroundColor: Colors.transparent,
          backgroundImage: AssetImage(!achievement.achievedMilestone ? ImageAsset.achievementLockBg : ImageAsset.achievementBg),
          child: Text(HelperUtil.formatNumberToK(achievement.milestoneStep)).extraBold().fontSize(38).color(!achievement.achievedMilestone? kWhiteColor10 : kPrimaryBlack).textScale(TextScaler.noScaling),
        ),
        if(achievement.isRewardable) CircleAvatar(
          maxRadius: AppThemeUtil.radius(13),
          backgroundColor: kPrimaryBlack,
          child: CircleAvatar(
            maxRadius: AppThemeUtil.radius(11),
            backgroundColor: const Color(0xFF394854),
            child: ZSvgIcon(
              SvgAsset.crown,
              size: AppThemeUtil.radius(13),
              color: kYellowColor,
            ),
          ),
        ).paddingOnly(bottom: HelperUtil.isIOS? 5 : 10, right: HelperUtil.isIOS? 5 : 10).alignBottomCenter(),
      ],
    );
  }
}
