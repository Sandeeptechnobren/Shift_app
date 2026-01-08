import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_theme_util.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/text_style.dart';


class AppPrimaryButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final Color? color;
  final TextStyle? textStyle;
  final double minWidth;
  final double height;
  final TextScaler? textScaler;
  final Color? borderColor;
  final double? fontSize;
  final Color? textColor;
  final double? radius;
  final bool isLoading;

  const AppPrimaryButton({
    super.key,
    required this.onPressed,
    this.text = '',
    this.color,
    this.textStyle,
    this.minWidth = 294.0,
    this.height = 56.0,
    this.textScaler,
    this.borderColor,
    this.fontSize,
    this.textColor,
    this.radius,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if(isLoading){
      return SizedBox(
        height: AppThemeUtil.height(height),
        child: MaterialButton(
          elevation: 0,
          highlightElevation: 0,
          disabledColor: AppThemeUtil.getThemeColor(kGreenColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(radius?? 100.0)),
            side: const BorderSide(color: Colors.transparent),
          ),
          onPressed: null,
          minWidth: AppThemeUtil.width(minWidth),
          height: AppThemeUtil.height(height),
          child: const ZLoading(size: 24),
        ),
      );
    }
    return SizedBox(
      height: AppThemeUtil.height(height),
      child: Theme(
        data: ThemeData(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: MaterialButton(
          elevation: 0,
          highlightElevation: 0,
          color: color?? AppThemeUtil.getThemeColor(kGreenColor),
          disabledColor: AppThemeUtil.getThemeColor(kDisabledColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(radius?? 100.0)),
            side: BorderSide(color: onPressed != null ? (borderColor?? AppThemeUtil.getThemeColor(kGreenColor)) : Colors.transparent),
          ),
          onPressed: onPressed,
          minWidth: AppThemeUtil.width(minWidth),
          height: AppThemeUtil.height(height),
          child: Text(
            text,
            style: textStyle?? kSemiBoldFontStyle.copyWith(
              fontSize: AppThemeUtil.fontSize(fontSize?? 18),
              color: onPressed != null ? AppThemeUtil.getThemeColor(textColor?? kBlackColor) : AppThemeUtil.getThemeColor(const Color(0x4CC6C6C7)),
            ),
            textScaler: textScaler,
          ),
        ),
      ),
    );
  }
}
