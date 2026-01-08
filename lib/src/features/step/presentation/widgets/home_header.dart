import 'package:fitness/src/features/step/presentation/widgets/home_tab_switcher.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.controller,
  });
  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppThemeUtil.radius(kWidthPadding),
        right: AppThemeUtil.radius(kWidthPadding),
        top: AppThemeUtil.radius(kWidthPadding),
        bottom: AppThemeUtil.radius(12),
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF293948),
        border: Border(
          bottom: BorderSide(
            color: kBorderColor,
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                ImageAsset.textLogo,
                height: AppThemeUtil.height(24.0),
                fit: BoxFit.cover,
              ),
              // ZSvgIcon(
              //   SvgAsset.bell,
              //   size: AppThemeUtil.radius(32.0),
              //   color: kWhiteColor.withOpacity(0.7),
              // )
            ],
          ),
          const VSpace(height: 20),
          HomeTabSwitcher(
            controller: controller,
            tabs: const [
              Tab(text: 'Home'),
              Tab(text: 'Groups'),
            ]
          ),
        ],
      ),
    );
  }
}
