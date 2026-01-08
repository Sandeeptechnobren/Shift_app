import 'package:fitness/core/constants/colors.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_theme_util.dart';

class ZLoading extends StatelessWidget {
  const ZLoading({super.key, this.color, this.size,});

  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppThemeUtil.radius(size?? 32.0),
      width: AppThemeUtil.radius(size?? 32.0),
      child: CircularProgressIndicator(
        color: color?? kWhiteColor,
        strokeWidth: 3,
      ),
    );
  }
}
