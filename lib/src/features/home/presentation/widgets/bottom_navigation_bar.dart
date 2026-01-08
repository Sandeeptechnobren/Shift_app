

import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/text_style.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  const HomeBottomNavigationBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  final int currentIndex;
  final void Function(int)? onTap;

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserViewModel>().getUser;

    final List<BottomNavigationBarItem> items = [
      BottomNavigationBarItem(
        icon: ZSvgIcon(
          currentIndex == 0 ? SvgAsset.running : SvgAsset.runningOutline,
          size: AppThemeUtil.radius(24.0),
          color: currentIndex == 0 ? kGreenColor : null,
        ).paddingSymmetric(vertical: 4.0),
        label: 'Walk',
      ),
      BottomNavigationBarItem(
        icon: ZSvgIcon(
          currentIndex == 1 ? SvgAsset.dialog : SvgAsset.dialogOutline,
          size: AppThemeUtil.radius(24.0),
        ).paddingSymmetric(vertical: 4.0),
        label: 'Community',
      ),
      if (user.hasActiveSubscription) // Only show Workout and Challenges if user has an active subscription
        ...[
          BottomNavigationBarItem(
            icon: ZSvgIcon(
              currentIndex == 2 ? SvgAsset.dumbell : SvgAsset.dumbellOutline,
              size: AppThemeUtil.radius(24.0),
            ).paddingSymmetric(vertical: 4.0),
            label: 'Workout',
          ),
          BottomNavigationBarItem(
            icon: ZSvgIcon(
              currentIndex == 3 ? SvgAsset.cup : SvgAsset.cupOutline,
              size: AppThemeUtil.radius(24.0),
            ).paddingSymmetric(vertical: 4.0),
            label: 'Challenges',
          ),
        ],
      BottomNavigationBarItem(
        icon: BaseView<UserViewModel>(
          builder: (context, consumer, child) {
            if (consumer.getUser.hasProfilePhoto) {
              return CircleAvatar(
                maxRadius: AppThemeUtil.radius(12),
                backgroundColor:
                currentIndex == (user.hasActiveSubscription ? 4 : 2)
                    ? kGreenColor
                    : Colors.transparent,
                child: NetworkImageView(
                  imageUrl: consumer.getUser.imagePath ?? '',
                  width: AppThemeUtil.radius(20),
                  height: AppThemeUtil.radius(20),
                  radius: 100,
                  shape: BoxShape.circle,
                ),
              ).paddingSymmetric(vertical: 4.0);
            }
            return ZSvgIcon(
              currentIndex == (user.hasActiveSubscription ? 4 : 2)
                  ? SvgAsset.userCircle
                  : SvgAsset.userCircleOutline,
              size: AppThemeUtil.radius(24.0),
            ).paddingSymmetric(vertical: 4.0);
          },
        ),
        label: 'Space',
      ),
    ];

    return Theme(
      data: ThemeData(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        backgroundColor: AppThemeUtil.getThemeColor(kPrimaryColor),
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: onTap,
        iconSize: AppThemeUtil.radius(24.0),
        selectedLabelStyle: kSemiBoldFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(12.0),
          color: AppThemeUtil.getThemeColor(kGreenColor),
          height: AppThemeUtil.getLineHeight(18.0, 12),
          letterSpacing: AppThemeUtil.getLetterSpacing(-0.13),
        ),
        unselectedLabelStyle: kMediumFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(12.0),
          color: AppThemeUtil.getThemeColor(kWhiteColor.withOpacity(0.3)),
          height: AppThemeUtil.getLineHeight(18.0, 12),
          letterSpacing: AppThemeUtil.getLetterSpacing(-0.13),
        ),
        selectedItemColor: AppThemeUtil.getThemeColor(kGreenColor),
        unselectedItemColor:
        AppThemeUtil.getThemeColor(kWhiteColor.withOpacity(0.3)),
        items: items,
      ),
    );
  }
}
