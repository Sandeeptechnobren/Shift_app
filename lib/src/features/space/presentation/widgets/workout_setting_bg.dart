import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';

class WorkoutSettingBackground extends StatelessWidget {
  final Widget? child;
  const WorkoutSettingBackground({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
        color: kWhiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
        border: Border.all(color: kWhiteColor.withOpacity(0.08)),
      ),
      child: child,
    );
  }
}
