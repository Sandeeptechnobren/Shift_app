
import 'package:fitness/core/constants/assets.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/utils/app_theme_util.dart';
import '../common/svg_icon.dart';

class FieldEye extends StatelessWidget {
  const FieldEye({
    super.key,
    required this.onPressed,
    this.isHidden = true,
  });

  final void Function()? onPressed;
  final bool isHidden;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: ZSvgIcon(
        isHidden? SvgAsset.eyeClose : SvgAsset.eye,
        size: AppThemeUtil.radius(12.0),
        color: AppThemeUtil.getThemeColor(kWhiteColor),
      )
    );
  }
}
