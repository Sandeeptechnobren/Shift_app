
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';

class NavHeader extends StatelessWidget {
  const NavHeader({
    super.key,
    required this.title,
    this.actions,
  });

  final String title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: AppThemeUtil.radius(kWidthPadding),
        right: AppThemeUtil.radius(kWidthPadding),
        top: AppThemeUtil.radius(kWidthPadding),
        bottom: AppThemeUtil.radius(2),
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF293948),
        border: Border(
          bottom: BorderSide(
            color: kBorderColor,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title).extraBold().fontSize(28).color(kWhiteColor),
          Row(
            children: actions?? [],
          ),
        ],
      ),
    );
  }
}
