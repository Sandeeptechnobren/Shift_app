
import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/app_theme_util.dart';

class CachedImageError extends StatelessWidget {
  const CachedImageError({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(10.0)),
      ),
      child: Icon(
        Icons.error,
        color: kWhiteColor,
        size: AppThemeUtil.radius(24.0),
      ),
    );
  }
}
