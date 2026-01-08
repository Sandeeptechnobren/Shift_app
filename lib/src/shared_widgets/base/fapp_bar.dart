
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/common.dart';
import '../../../core/utils/app_theme_util.dart';
import '../common/svg_icon.dart';


class FAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppBar appBar;
  final String? title;
  final void Function() onPressed;
  final List<Widget>? actions;
  final bool hasLeading;
  final bool hasBottomBorder;
  final Color? appBarBackgroundColor;
  final double? titleFontSize;
  final Widget? titleWidget;
  final Color? backIconBackgroundColor;
  final Color? backIconColor;

  const FAppBar({
    super.key,
    required this.appBar,
    this.title,
    required this.onPressed,
    this.actions,
    this.hasLeading = true,
    this.hasBottomBorder = true,
    this.appBarBackgroundColor,
    this.titleFontSize,
    this.titleWidget,
    this.backIconBackgroundColor,
    this.backIconColor,
  });

  @override
  Size get preferredSize => Size.fromHeight(appBar.preferredSize.height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      centerTitle: false,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      backgroundColor: appBarBackgroundColor?? kPrimary300,
      shape: Border(bottom: hasBottomBorder? const BorderSide(color: Color(0x19F4F5F6)) : BorderSide.none),
      flexibleSpace: Row(
        children: [
          if(hasLeading) Container(
            width: AppThemeUtil.radius(48.0),
            height: AppThemeUtil.radius(28.0),
            decoration: BoxDecoration(
              color: backIconBackgroundColor?? kGreenColor,
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(32.0)),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppThemeUtil.width(12.0),
              vertical: AppThemeUtil.height(6.0),
            ),
            child: ZSvgIcon(
              SvgAsset.arrowLeft,
              size: AppThemeUtil.radius(16.0),
              color: backIconColor?? kPrimaryBlack,
            ),
          ).onPressed(onPressed),
          titleWidget?? Text(
            title?? '',
          ).bold().fontSize(titleFontSize?? 20.0).color(kWhiteColor).letterSpacing(-1.1).overflowText(TextOverflow.ellipsis)
              .paddingOnly(
            left: hasLeading? 12.0 : 0.0,
            top: hasLeading? 0.0: 16.0,
          ).flexible(),
        ],
      ).paddingLTRB(
        kWidthPadding,
        MediaQuery.of(context).viewPadding.top + 16,
        kWidthPadding,
        8.0,
      ),
      actions: actions ?? [],
    );
  }
}