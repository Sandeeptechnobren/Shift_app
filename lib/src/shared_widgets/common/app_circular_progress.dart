import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:flutter/material.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';

class AppCircularProgress extends StatelessWidget {
  const AppCircularProgress({
    super.key,
    this.valueNotifier,
  });

  final ValueNotifier<double>? valueNotifier;

  @override
  Widget build(BuildContext context) {
    return SimpleCircularProgressBar(
      valueNotifier: valueNotifier?? ValueNotifier<double>(0),
      mergeMode: true,
      progressColors: const [kGreenColor],
      progressStrokeWidth: AppThemeUtil.width(15),
      backStrokeWidth: AppThemeUtil.width(15),
      backColor: const Color(0x26E0F6FA),
      size: AppThemeUtil.radius(130),
      animationDuration: 2,
    );
  }
}
