

import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';

class HomeTabSwitcher extends StatelessWidget {
  const HomeTabSwitcher({
    super.key,
    required this.controller,
    required this.tabs,
  });

  final TabController controller;
  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppThemeUtil.height(44),
      decoration: BoxDecoration(
        color: AppThemeUtil.getThemeColor(kWhiteColor.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(32.0)),
      ),
      width: double.infinity,
      child: Theme(
        data: ThemeData(
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: TabBar(
          controller: controller,
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: kWhiteColor,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: kPrimaryColor,
          ),
          labelStyle: kMediumFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(16),
            color: kWhiteColor,
          ),
          unselectedLabelStyle: kMediumFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(16),
            color: kWhiteColor50,
          ),
          tabs: tabs,
        ),
      ).paddingAll(2.0),
    );
  }
}
