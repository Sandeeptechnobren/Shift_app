
import 'dart:ui';

import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/assets.dart';
import '../../../core/constants/common.dart';
import '../../../core/utils/app_theme_util.dart';
import '../common/svg_icon.dart';

class PopupModalBody extends StatelessWidget {
  const PopupModalBody({
    super.key,
    required this.child,
    this.title,
    this.titleWidget,
    this.verticalPadding,
    this.horizontalPadding,
    this.alignment,
    this.actions,
    this.titleFontSize,
  });

  final Widget child;
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final double? verticalPadding;
  final double? horizontalPadding;
  final AlignmentGeometry? alignment;
  final double? titleFontSize;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
          side: const BorderSide(color: Color(0xFF405D74))
        ),
        alignment: alignment?? Alignment.bottomCenter,
        elevation: 0.0,
        insetPadding: EdgeInsets.symmetric(
          vertical: AppThemeUtil.height(kWidthPadding),
          horizontal: AppThemeUtil.width(kWidthPadding),
        ),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        contentPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        backgroundColor: AppThemeUtil.getThemeColor(kPrimaryColor),
        title: titleWidget?? Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title?? '').extraBold().fontSize(titleFontSize?? 36.0).color(kWhiteColor).letterSpacing(-1.1).flexible(),
            Container(
              height: AppThemeUtil.radius(40.0),
              width: AppThemeUtil.radius(40.0),
              padding: EdgeInsets.all(AppThemeUtil.radius(8.0)),
              decoration: BoxDecoration(
                  color: kGreenColor,
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
              ),
              child: ZSvgIcon(
                SvgAsset.close,
                size: AppThemeUtil.radius(24.0),
                color: kPrimaryBlack,
              ),
            ).onPressed((){
              AppNavigator.pop(context);
            }),
          ],
        ).paddingOnly(left: 16.0, right: 16.0, top: 12.0),
        content: Builder(
          builder: (context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(
                horizontal: AppThemeUtil.width(horizontalPadding?? 16.0),
                vertical: AppThemeUtil.height(verticalPadding?? 16.0),
              ),
              child: child,
            );
          },
        ),
        actions: actions,
      ),
    );
  }
}
