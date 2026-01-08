import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';

class UserChallengeItem extends StatelessWidget {
  const UserChallengeItem({
    super.key,
    required this.icon,
    required this.value,
    required this.status,
  });

  final String icon;
  final String value;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeUtil.width(24),
            vertical: AppThemeUtil.height(8),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(32)),
            color: kYellowColor10,
          ),
          child: ZSvgIcon(
            icon,
            size: AppThemeUtil.radius(16),
            color: kYellowColor,
          ),
        ),
        const VSpace(height: 4),
        Text(value).bold().fontSize(14).color(kWhiteColor),
        Text(status).regular().fontSize(12).color(kWhiteColor50),
      ],
    );
  }
}
