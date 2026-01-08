import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:flutter/material.dart';

class StatisticItem extends StatelessWidget {
  const StatisticItem({
    super.key,
    required this.leftText,
    required this.centerText,
    required this.rightText,
    this.greaterThanRight = false,
  });

  final String leftText;
  final String centerText;
  final String rightText;
  final bool greaterThanRight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppThemeUtil.radius(8)),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: kWhiteColor.withOpacity(0.05),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: kWhiteColor.withOpacity(0.08),
          ),
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppThemeUtil.width(12),
              vertical: AppThemeUtil.height(2),
            ),
            decoration: ShapeDecoration(
              color: kWhiteColor.withOpacity(0.12),
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: kWhiteColor.withOpacity(0.08),
                ),
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
              ),
            ),
            child: Text(leftText).semiBold().fontSize(16.0).color( greaterThanRight? kYellowColor : kWhiteColor).letterSpacing(-0.32),
          ),
          const HSpace(width: 12),
          Text(centerText).regular().fontSize(14).color(kWhiteColor.withOpacity(0.6)).letterSpacing(-0.28),
          const HSpace(width: 12),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppThemeUtil.width(12),
              vertical: AppThemeUtil.height(2),
            ),
            decoration: ShapeDecoration(
              color: kWhiteColor.withOpacity(0.12),
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: kWhiteColor.withOpacity(0.08),
                ),
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
              ),
            ),
            child: Text(rightText).semiBold().fontSize(16.0).color(greaterThanRight? kWhiteColor : kYellowColor).letterSpacing(-0.32),
          ),
        ],
      ),
    );
  }
}
