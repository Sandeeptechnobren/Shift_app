import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/utils/app_theme_util.dart';

class TagItem extends StatelessWidget {
  const TagItem({
    super.key,
    this.padding,
    this.bgColor,
    this.tagWidget,
    this.text,
    this.textColor,
    this.fontSize,
    this.borderColor,
  });

  final EdgeInsetsGeometry? padding;
  final Color? bgColor;
  final Widget? tagWidget;
  final String? text;
  final Color? textColor;
  final Color? borderColor;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: padding?? EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(8),
        vertical: AppThemeUtil.height(4),
      ),
      decoration: BoxDecoration(
        color: bgColor?? kWhiteColor15,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
        border: Border.all(color: borderColor?? Colors.transparent),
      ),
      child: tagWidget?? Text(text?? '').bold().fontSize(fontSize?? 14).color(textColor?? kWhiteColor50),
    );
  }
}
