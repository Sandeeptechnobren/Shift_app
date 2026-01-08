import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import 'workout_time.dart';

class PlanItem extends StatelessWidget {
  const PlanItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: AppThemeUtil.height(307),
          width: AppThemeUtil.width(254),
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(ImageAsset.fj2),fit: BoxFit.cover),
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Arms Beginner').extraBold().fontSize(20).color(kWhiteColor),
            const VSpace(height: 8),
            const WorkoutTime(
              burned: '356 Kal',
              time: '8 Hrs',
              bgColor: kWhiteColor30,
              borderColor: kWhiteColor10,
            ),
          ],
        ).position(bottom: 12, left: 12),
      ],
    );
  }
}
