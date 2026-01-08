import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';


class ProfileTab extends StatelessWidget {
  const ProfileTab({
    super.key,
    required this.text,
    this.svgName,
    this.trailingText,
    this.iconColor,
    this.cardColor,
    this.trailingIconColor,
    this.textColor,
    this.trailingIcon,
    this.icon,
    required this.onTap,
  });

  final String text;
  final String? svgName;
  final dynamic trailingText;
  final Color? iconColor;
  final Color? cardColor;
  final Color? trailingIconColor;
  final Color? textColor;
  final Widget? trailingIcon;
  final Widget? icon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: AppThemeUtil.radius(46),
              height: AppThemeUtil.radius(46),
              decoration: BoxDecoration(
                  color: cardColor ?? kBorderColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
              ),
              padding: EdgeInsets.all(AppThemeUtil.radius(11)),
              child: icon ?? ZSvgIcon(
                svgName ?? '',
                size: AppThemeUtil.radius(24),
                color: iconColor,
              ),
            ),
            const HSpace(width: 16),
            Text(text).regular().fontSize(16.0).color(textColor?? kWhiteColor),
          ],
        ).flexible(),
        if(trailingText !=null) ...[
          Text("$trailingText").color(kGreenColor).extraBold().fontSize(16),
          const HSpace(width: 10),
        ],
        trailingIcon ?? ZSvgIcon(
          SvgAsset.altArrowRight,
          size: AppThemeUtil.radius(32),
          color: trailingIconColor ?? kWhiteColor,
        ),
      ],
    ).onPressed(onTap);
  }
}
