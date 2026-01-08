import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class WorkoutTime extends StatelessWidget {
  const WorkoutTime({
    super.key,
    required this.burned,
    required this.time,
    this.bgColor,
    this.borderColor,
  });

  final String burned;
  final String time;
  final Color? bgColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Container(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: AppThemeUtil.width(12),
        //     vertical: AppThemeUtil.height(8),
        //   ),
        //   decoration: BoxDecoration(
        //       color: bgColor?? kWhiteColor10,
        //       border: Border.all(color: borderColor?? kWhiteColor5),
        //       borderRadius: BorderRadius.circular(100)
        //   ),
        //   child: Row(
        //     children: [
        //       ZSvgIcon(
        //         SvgAsset.fire,
        //         size: AppThemeUtil.radius(16),
        //         color: kYellowColor,
        //       ),
        //       const HSpace(width: 8),
        //       Text(burned).regular().fontSize(12).color(kWhiteColor),
        //     ],
        //   ),
        // ),
        // const HSpace(width: 12),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeUtil.width(12),
            vertical: AppThemeUtil.height(8),
          ),
          decoration: BoxDecoration(
              color: bgColor?? kWhiteColor10,
              border: Border.all(color: borderColor?? kWhiteColor5),
              borderRadius: BorderRadius.circular(100)
          ),
          child: Row(
            children: [
              ZSvgIcon(
                SvgAsset.clock,
                size: AppThemeUtil.radius(16),
                color: kWhiteColor,
              ),
              const HSpace(width: 8),
              Text(time).regular().fontSize(12).color(kWhiteColor),
            ],
          ),
        ),
      ],
    );
  }
}
