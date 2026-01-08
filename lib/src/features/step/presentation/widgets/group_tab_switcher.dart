

import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';

class GroupTabSwitcher extends StatelessWidget {
  const GroupTabSwitcher({
    super.key,
    required this.controller,
    required this.tabs,
    this.labelPadding,
  });

  final TabController controller;
  final List<Widget> tabs;
  final EdgeInsetsGeometry? labelPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppThemeUtil.height(45),
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(kWidthPadding),
      ),
      child: Theme(
        data: ThemeData(
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: TabBar(
          padding: EdgeInsets.zero,
          controller: controller,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment(0.00, -1.00),
              end: Alignment(0, 1),
              colors: [Color(0x00293948), Color(0x2600CBA0)],
            ),
            border: Border(bottom: BorderSide(color: kGreenColor, width: AppThemeUtil.height(3))),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppThemeUtil.radius(12)),
              topRight: Radius.circular(AppThemeUtil.radius(12)),
            ),
          ),
          labelStyle: kBoldFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(16),
            color: kGreenColor,
          ),
          unselectedLabelStyle: kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(16),
            color: kWhiteColor50,
          ),
          tabs: tabs,
          labelPadding: labelPadding,
        ),
      ).paddingAll(2.0),
    );
  }
}
