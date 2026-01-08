
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/dashed_border.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../widgets/profile_tab.dart';
import '../widgets/workout_setting_bg.dart';

class EquipmentWeightScreen extends StatefulWidget {
  const EquipmentWeightScreen({super.key});

  @override
  State<EquipmentWeightScreen> createState() => _EquipmentWeightScreenState();
}

class _EquipmentWeightScreenState extends State<EquipmentWeightScreen> {
  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
    title: "Equipment weight",
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
        child: Column(
          children: [
            GestureDetector(
              child: DashedBorder(
                radius: Radius.circular(AppThemeUtil.radius(15)),
                color: kGreenColor40,
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: kGreenColor10, // dark teal bg
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon
                      Container(
                        padding: const EdgeInsets.only(left: 20,right: 20,top: 12,bottom: 12),
                        decoration: BoxDecoration(
                          color: kGreenColor10,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ZSvgIcon(
                          SvgAsset.equipmentWeight,
                          size: AppThemeUtil.radius(24),
                          color: kGreenColor,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Text
                      Text(
                        "+ Add a weight",
                      ).fontSize(14).regular().color(kGreenColor),
                    ],
                  ),
                ),
              ),
            ),
            VSpace(height: 20),
            WorkoutSettingBackground(
              child: ProfileTab(
                text: 'Equipment weight',
                svgName: SvgAsset.equipmentWeight,
                onTap: () {
                },
              ),
            ),
          ],
        ),
      ),
    ),
      
    );
  }
}
