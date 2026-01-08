import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/v_space.dart';
import 'challenge_achievement_card.dart';

class ChallengeAchievementUpperContent extends StatelessWidget {
  const ChallengeAchievementUpperContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const VSpace(height: 16),
        const ChallengeAchievementCard(),
        const VSpace(height: 20),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeUtil.width(16),
            vertical: AppThemeUtil.height(12),
          ),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
              color: kWhiteColor.withOpacity(0.08),
              border: Border.all(color: kWhiteColor10)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('These are the total number of steps you have accumulated ever since you joined the challenge aside your daily caps. Get rewarded when you reach special milestones.').regular().fontSize(12).color(kWhiteColor50).flexible(),
              const HSpace(width: 16),
              CircleAvatar(
                maxRadius: AppThemeUtil.radius(31.5),
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage(ImageAsset.achievementBg1),
                child: ZSvgIcon(
                  SvgAsset.crown,
                  size: AppThemeUtil.radius(20),
                  color: kBlackColor,
                ),
              )
            ],
          ),
        ),
        const VSpace(height: 24),
      ],
    );
  }
}
