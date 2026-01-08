import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/workout/presentation/widgets/workout_time.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/v_space.dart';

class QuickWorkoutItem extends StatelessWidget {
  const QuickWorkoutItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
        color: kWhiteColor10,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
      ),
      child: Row(
        children: [
          Container(
            width: AppThemeUtil.radius(90),
            height: AppThemeUtil.radius(90),
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(ImageAsset.fj3)),
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(8))
            ),
          ),
          const HSpace(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Legs Beginner').extraBold().fontSize(20).color(kWhiteColor),
              const VSpace(height: 2),
              const Text('12 Exercises').regular().fontSize(14).color(kWhiteColor50),
              const VSpace(height: 8),
              const WorkoutTime(
                burned: '356 Kal',
                time: '50 Hrs',
              ),
            ],
          )
        ],
      ),
    );
  }
}
