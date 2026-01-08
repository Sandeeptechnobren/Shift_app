import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/v_space.dart';

class WorkoutTracker extends StatelessWidget {
  const WorkoutTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(4)),
          decoration: BoxDecoration(
              color: kYellowColor20,
              border: Border.all(color: kWhiteColor15),
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
          ),
          height: AppThemeUtil.height(99),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Weight').extraBold().fontSize(16).color(kWhiteColor50),
              const VSpace(height: 4),
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                padding: EdgeInsets.all(AppThemeUtil.radius(4)),
                decoration: BoxDecoration(
                    color: kWhiteColor5,
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
                ),
                child: const Text('74 kg').bold().fontSize(32).color(kWhiteColor),
              ).flexible(),
            ],
          ),
        ).flexible(),
        const HSpace(width: 12),
        Container(
          padding: EdgeInsets.all(AppThemeUtil.radius(4)),
          height: AppThemeUtil.height(99),
          decoration: BoxDecoration(
              color: kGreenColor20,
              border: Border.all(color: kWhiteColor15),
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Height').extraBold().fontSize(16).color(kWhiteColor50),
              const VSpace(height: 4),
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                padding: EdgeInsets.all(AppThemeUtil.radius(4)),
                decoration: BoxDecoration(
                    color: kWhiteColor5,
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
                ),
                child: const Text('184 cm').bold().fontSize(32).color(kWhiteColor),
              ).flexible(),
            ],
          ),
        ).flexible(),
        // SizedBox(
        //   width: double.infinity,
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //       Container(
        //         width: double.infinity,
        //         padding: EdgeInsets.all(AppThemeUtil.radius(4)),
        //         decoration: BoxDecoration(
        //             color: kYellowColor20,
        //             border: Border.all(color: kWhiteColor15),
        //             borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
        //         ),
        //         child: Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             const Text('Weight').extraBold().fontSize(16).color(kWhiteColor50),
        //             const VSpace(height: 4),
        //             Container(
        //               width: double.infinity,
        //               alignment: Alignment.center,
        //               padding: EdgeInsets.all(AppThemeUtil.radius(4)),
        //               decoration: BoxDecoration(
        //                   color: kWhiteColor5,
        //                   borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
        //               ),
        //               child: const Text('74 kg').bold().fontSize(32).color(kWhiteColor),
        //             ).flexible(),
        //           ],
        //         ),
        //       ).flexible(),
        //       const VSpace(height: 12),
        //       Container(
        //         padding: EdgeInsets.all(AppThemeUtil.radius(4)),
        //         decoration: BoxDecoration(
        //             color: kGreenColor20,
        //             border: Border.all(color: kWhiteColor15),
        //             borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
        //         ),
        //         child: Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             const Text('Height').extraBold().fontSize(16).color(kWhiteColor50),
        //             const VSpace(height: 4),
        //             Container(
        //               width: double.infinity,
        //               alignment: Alignment.center,
        //               padding: EdgeInsets.all(AppThemeUtil.radius(4)),
        //               decoration: BoxDecoration(
        //                   color: kWhiteColor5,
        //                   borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
        //               ),
        //               child: const Text('18.5').bold().fontSize(32).color(kWhiteColor),
        //             ).flexible(),
        //           ],
        //         ),
        //       ).flexible(),
        //     ],
        //   ),
        // ).flexible(),
      ],
    );
  }
}
