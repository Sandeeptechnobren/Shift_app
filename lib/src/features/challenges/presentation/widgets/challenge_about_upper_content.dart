import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/utils/app_theme_util.dart';

class ChallengeAboutUpperContent extends StatelessWidget {
  const ChallengeAboutUpperContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppThemeUtil.height(20)),
      width: double.infinity,
      height: AppThemeUtil.height(205),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
        image: DecorationImage(
          image: AssetImage(ImageAsset.challengeAboutBg),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
