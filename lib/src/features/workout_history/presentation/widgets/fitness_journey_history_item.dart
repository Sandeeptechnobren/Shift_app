import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/linear_percent_indicator.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';

class FitnessJourneyHistoryItem extends StatelessWidget {
  const FitnessJourneyHistoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppThemeUtil.width(377),
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
        color: kWhiteColor10,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: AppThemeUtil.radius(90),
                height: AppThemeUtil.radius(90),
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(ImageAsset.workoutHistory)),
                    borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(8))),
              ),
              const HSpace(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Phase 1')
                      .extraBold()
                      .fontSize(20)
                      .color(kWhiteColor),
                  const VSpace(height: 8),
                  LinearPercentIndicator(
                    lineHeight: AppThemeUtil.height(20),
                    barRadius: Radius.circular(AppThemeUtil.radius(100)),
                    percent: 1,
                    progressColor: kGreenDeepColor,
                    backgroundColor: kWhiteColor10,
                    width: AppThemeUtil.width(240),
                    padding: EdgeInsets.zero,
                    center: Text(
                      "100%",
                      style: TextStyle(
                        color: kBlackColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const VSpace(height: 12),
                  Row(
                    children: [
                      const Text('Duration:')
                          .bold()
                          .fontSize(12)
                          .color(kWhiteColor),
                      const HSpace(width: 12),
                      ZSvgIcon(
                        SvgAsset.calendar,
                        size: AppThemeUtil.radius(16),
                        color: kWhiteColor,
                      ),
                      const HSpace(width: 4),
                      const Text('26th - 21st September')
                          .bold()
                          .fontSize(12)
                          .color(kWhiteColor),
                    ],
                  ),
                ],
              )
            ],
          ),
          const VSpace(height: 16),
          const SizedBox(
            width: 330,
            child: Divider(
              height: 0,
              color: kWhiteColor5,
            ),
          ),
          const VSpace(height: 8),
          const Text('Week 1').extraBold().fontSize(16).color(kWhiteColor60),
          const VSpace(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              4,
              (index) => Container(
                margin: EdgeInsets.symmetric(horizontal: AppThemeUtil.width(4)),
                padding: EdgeInsets.symmetric(horizontal: 14),
                height: AppThemeUtil.height(40),
                width: AppThemeUtil.width(75),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: kGreenColor30,
                    borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(32))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: kGreenDeepColor,
                      radius: AppThemeUtil.radius(12),
                      child: Icon(Icons.check,size: 10,),
                    ),
                    const HSpace(width: 6),
                    Text((index + 1).toString())
                        .semiBold()
                        .fontSize(14)
                        .color(kWhiteColor),
                  ],
                ),
              ).flexible(),
            ),
          )
        ],
      ),
    );
  }
}
