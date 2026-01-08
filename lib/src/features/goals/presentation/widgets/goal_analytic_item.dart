import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';

class GoalAnalyticItem extends StatelessWidget {
  const GoalAnalyticItem({
    super.key,
    required this.text,
    required this.stepCount,
    this.rightText,
  });

  final String text;
  final int stepCount;
  final String? rightText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
        color: kWhiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text).regular().fontSize(12.0).color(kWhiteColor.withOpacity(0.5)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${stepCount.toString().toCurrencyFormat} ',
                      style: kBoldFontStyle.copyWith(
                        color: kWhiteColor,
                        fontSize: AppThemeUtil.fontSize(16),
                        letterSpacing: AppThemeUtil.getLetterSpacing(-0.18),
                      ),
                    ),
                    TextSpan(
                      text: rightText?? 'Steps',
                      style: kRegularFontStyle.copyWith(
                        color: kWhiteColor,
                        fontSize: AppThemeUtil.fontSize(16),
                        letterSpacing: AppThemeUtil.getLetterSpacing(-0.18),
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              if(text.toLowerCase() == 'daily goal') ...[
                const HSpace(width: 12),
                ZSvgIcon(
                  SvgAsset.pen,
                  size: AppThemeUtil.radius(16),
                  color: kGreenColor,
                ),
              ]
            ],
          )
        ],
      ),
    );
  }
}
