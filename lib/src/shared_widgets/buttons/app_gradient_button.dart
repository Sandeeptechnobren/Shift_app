import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_theme_util.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/text_style.dart';


class AppGradientButton extends StatelessWidget {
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
  final Widget? textWidget;

  const AppGradientButton({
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
    this.textWidget,
  });

  @override
  Widget build(BuildContext context) {
    if(isLoading){
      return Container(
        height: AppThemeUtil.height(height),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment(1.00, -0.03),
            end: Alignment(-1, 0.03),
            colors: [Color(0xFF00CBA0), Color(0xFFFAD157)],
          ),
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(radius?? 100.0)),
        ),
        child: MaterialButton(
          elevation: 0,
          highlightElevation: 0,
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
    return Opacity(
      opacity: onPressed == null ? 0.30 : 1,
      child: Container(
        height: AppThemeUtil.height(height),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment(1.00, -0.03),
            end: Alignment(-1, 0.03),
            colors: [Color(0xFF00CBA0), Color(0xFFFAD157)],
          ),
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(radius?? 100.0)),
        ),
        child: Theme(
          data: ThemeData(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: MaterialButton(
            elevation: 0,
            highlightElevation: 0,
            onPressed: onPressed,
            minWidth: AppThemeUtil.width(minWidth),
            height: AppThemeUtil.height(height),
            child: textWidget ?? Text(
              text,
              style: textStyle?? kSemiBoldFontStyle.copyWith(
                fontSize: AppThemeUtil.fontSize(fontSize?? 18),
                color: onPressed != null ? AppThemeUtil.getThemeColor(textColor?? kBlackColor) : kPrimaryBlack,
              ),
              textScaler: textScaler,
            ),
          ),
        ),
      ),
    );
  }
}
