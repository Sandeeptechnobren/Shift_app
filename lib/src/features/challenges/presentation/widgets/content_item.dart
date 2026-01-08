
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/text_style.dart';

class ContentItem extends StatelessWidget {
  const ContentItem({
    super.key,
    required this.regularText,
    this.boldText = '',
    required this.assetName,
    this.iconColor,
    this.regularColor,
    this.swapTextVariant = false,
  });

  final String regularText;
  final String boldText;
  final String assetName;
  final Color? iconColor;
  final Color? regularColor;
  final bool swapTextVariant;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppThemeUtil.radius(46),
          height: AppThemeUtil.radius(46),
          decoration: BoxDecoration(
            color: kWhiteColor10,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(AppThemeUtil.radius(11)),
          child: ZSvgIcon(
            assetName,
            size: AppThemeUtil.radius(24),
            color: iconColor,
          ),
        ),
        const HSpace(width: 16),
        RichText(
          text: TextSpan(
              text: regularText,
              style: swapTextVariant ?
              kBoldFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(16),
                  color: kWhiteColor,
                  height: AppThemeUtil.getLineHeight(22, 16)
              )
              :kRegularFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(16),
                  color: regularColor?? kWhiteColor70,
                  height: AppThemeUtil.getLineHeight(22, 16)
              ),
              children: [
                TextSpan(
                  text: boldText,
                  style: swapTextVariant? kRegularFontStyle.copyWith(
                      fontSize: AppThemeUtil.fontSize(16),
                      color: regularColor?? kWhiteColor70,
                      height: AppThemeUtil.getLineHeight(22, 16)
                  )
                  :kBoldFontStyle.copyWith(
                      fontSize: AppThemeUtil.fontSize(16),
                      color: kWhiteColor,
                      height: AppThemeUtil.getLineHeight(22, 16)
                  ),
                ),
              ]
          ),
        ).flexible(),
      ],
    );
  }
}
