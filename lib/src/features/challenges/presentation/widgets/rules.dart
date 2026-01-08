
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../shared_widgets/common/v_space.dart';
import 'content_item.dart';

class Rules extends StatelessWidget {
  const Rules({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
          color: kWhiteColor5,
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
      ),
      child: Column(
        children: [
          ContentItem(
            regularText: 'No Running: ',
            swapTextVariant: true,
            assetName: SvgAsset.running2,
            iconColor: kWhiteColor50,
            regularColor: kWhiteColor,
            boldText: 'Please refrain from running during the challenge. Only walking steps will be counted towards your total.',
          ),
          const VSpace(height: 32),
          ContentItem(
            regularText: 'Mobility Devices: ',
            assetName: SvgAsset.bicycle,
            swapTextVariant: true,
            regularColor: kWhiteColor,
            boldText: 'The use of mobility vehicles, bikes, hoverboards, and similar aids is not permitted. This challenge is all about walking!',
          ),
        ],
      ),
    );
  }
}
