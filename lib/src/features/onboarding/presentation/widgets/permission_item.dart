import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class PermissionItem extends StatelessWidget {
  const PermissionItem({
    super.key,
    required this.title,
    required this.description,
    required this.assetImage
  });

  final String title;
  final String description;
  final String assetImage;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppThemeUtil.radius(40),
          height: AppThemeUtil.radius(40),
          margin: EdgeInsets.only(top: AppThemeUtil.height(8)),
          padding: EdgeInsets.all(AppThemeUtil.radius(8)),
          decoration: BoxDecoration(
              color: kWhiteColor10,
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(8))
          ),
          child: ZSvgIcon(
            assetImage,
            size: AppThemeUtil.radius(24),
            color: title.toLowerCase() == 'record steps' ? kWhiteColor60 : kWhiteColor,
          ),
        ),
        const HSpace(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title).extraBold().fontSize(20).color(kWhiteColor),
            Text(description).regular().fontSize(14).color(kWhiteColor50),
          ],
        ).flexible(),
      ],
    );
  }
}
