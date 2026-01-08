import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/utils/app_theme_util.dart';

class CustomRadioButton extends StatelessWidget {
  const CustomRadioButton({super.key, this.selected = false,});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      alignment: Alignment.center,
      duration: const Duration(milliseconds: 300),
      width: AppThemeUtil.radius(24),
      height: AppThemeUtil.radius(24),
      decoration: BoxDecoration(
        border: Border.all(color: kWhiteColor30),
        shape: BoxShape.circle,
      ),
      child: selected ? CircleAvatar(
        maxRadius: AppThemeUtil.radius(7),
        backgroundColor: kGreenColor,
      ) : null,
    );
  }
}
