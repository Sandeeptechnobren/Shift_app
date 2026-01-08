

import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/goals/domain/models/comparison/comparison_model.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class WinnerCard extends StatelessWidget {
  const WinnerCard({super.key, required this.comparison,});

  final ComparisonModel comparison;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF293948),
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
      ),
      child: Container(
        padding: EdgeInsets.all(AppThemeUtil.radius(20)),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          gradient: const LinearGradient(
            begin: Alignment(0.00, -1.00),
            end: Alignment(0, 1),
            colors: [Color(0x1E00CBA0), Color(0x00233849)],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                comparison.userStatistics.user.hasProfilePhoto ?
                NetworkImageView(
                  imageUrl: comparison.userStatistics.user.getProfilePhoto,
                  height: AppThemeUtil.radius(80),
                  width: AppThemeUtil.radius(80),
                  radius: 100,
                  shape: BoxShape.circle,
                )
                :
                CircleAvatar(
                  maxRadius: AppThemeUtil.radius(40),
                  backgroundColor: const Color(0xFF445563),
                  child: ZSvgIcon(
                    SvgAsset.user,
                    size: AppThemeUtil.radius(40.0),
                  ),
                ),
                const VSpace(height: 8),
                comparison.userStatistics.winner ?
                Container(
                  width: AppThemeUtil.width(80),
                  height: AppThemeUtil.height(27),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: kYellowColor,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: kWhiteColor.withOpacity(0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text('Won').bold().color(kPrimaryBlack).fontSize(16).letterSpacing(-0.32).textScale(TextScaler.noScaling),
                )
                :
                Container(
                  width: AppThemeUtil.width(80),
                  height: AppThemeUtil.height(27),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: kWhiteColor.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: kWhiteColor.withOpacity(0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text('Lost').semiBold().color(kWhiteColor).fontSize(16).letterSpacing(-0.32).textScale(TextScaler.noScaling),
                ),
              ],
            ),
            const Text('VS').extraBold().fontSize(36).color(kGreenColor),
            Column(
              children: [
                comparison.friendStatistics.user.hasProfilePhoto ?
                NetworkImageView(
                  imageUrl: comparison.friendStatistics.user.getProfilePhoto,
                  height: AppThemeUtil.radius(80),
                  width: AppThemeUtil.radius(80),
                  radius: 100,
                  shape: BoxShape.circle,
                )
                    :
                CircleAvatar(
                  maxRadius: AppThemeUtil.radius(40),
                  backgroundColor: const Color(0xFF445563),
                  child: ZSvgIcon(
                    SvgAsset.user,
                    size: AppThemeUtil.radius(40.0),
                  ),
                ),
                const VSpace(height: 8),
                comparison.friendStatistics.winner ?
                Container(
                  width: AppThemeUtil.width(80),
                  height: AppThemeUtil.height(27),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: kYellowColor,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: kWhiteColor.withOpacity(0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text('Won').bold().color(kPrimaryBlack).fontSize(16).letterSpacing(-0.32).textScale(TextScaler.noScaling),
                )
                    :
                Container(
                  width: AppThemeUtil.width(80),
                  height: AppThemeUtil.height(27),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: kWhiteColor.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: kWhiteColor.withOpacity(0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: const Text('Lost').semiBold().color(kWhiteColor).fontSize(16).letterSpacing(-0.32).textScale(TextScaler.noScaling),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}