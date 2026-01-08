import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../shared_widgets/common/custom_radio_button.dart';

class LevelCard extends StatelessWidget {
  const LevelCard({
    super.key,
    this.selected = false,
    required this.title,
    required this.description,
    required this.steps,
    required this.imageUrl,
  });

  final bool selected;
  final String title;
  final String description;
  final int steps;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
        color: kWhiteColor10,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
        border: Border.all(color: selected? kGreenColor : Colors.transparent),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkImageView(
            imageUrl: imageUrl,
            width: AppThemeUtil.radius(90),
            height: AppThemeUtil.radius(90),
            radius: 8,
          ),
          const HSpace(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title).extraBold().fontSize(20).color(kWhiteColor),
                  CustomRadioButton(selected: selected),
                ],
              ),
              const VSpace(height: 12),
              Text(description).regular().fontSize(12).color(kWhiteColor50),
              const VSpace(height: 20),
              Row(
                children: [
                  ZSvgIcon(
                    SvgAsset.running,
                    size: AppThemeUtil.radius(16),
                    color: kWhiteColor50,
                  ),
                  const HSpace(width: 8),
                  Text(steps.toString().toCurrencyFormat).extraBold().fontSize(20).color(kGreenColor),
                  const HSpace(width: 4),
                  const Text('STEPS').extraBold().fontSize(20).color(kWhiteColor50),
                ],
              ),
            ],
          ).flexible(),
        ],
      ),
    );
  }
}
