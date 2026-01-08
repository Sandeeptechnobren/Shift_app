
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/WCounter.dart';

class ChallengeStarterButton extends StatelessWidget {
  const ChallengeStarterButton({
    super.key,
    required this.dailyStep,
  });

  final int dailyStep;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: UniqueKey(),
      decoration: BoxDecoration(
          color: kYellowColor,
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(24),
        vertical: AppThemeUtil.height(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          WCounter(
            begin: dailyStep.toDouble(),
            end: dailyStep.toDouble(),
            separator: ',',
            style: kExtraBoldFontStyle.copyWith(
              fontSize: AppThemeUtil.fontSize(24),
              color: kPrimaryBlack,
            ),
            onEnd: (value) async{},
          ),
          const HSpace(width: 3),
          const Text('STEPS').extraBold().fontSize(24).color(kPrimaryBlack).textScale(TextScaler.noScaling),
        ],
      ),
    );
  }
}
