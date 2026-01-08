import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/shimmer_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme_util.dart';

class MyGroupLoadingEffect extends StatelessWidget {
  const MyGroupLoadingEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppThemeUtil.height(200),
      decoration: BoxDecoration(
          color: AppThemeUtil.getThemeColor(kDisabledColor),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: kDisabledColor)
      ),
    ).applyShimmer().paddingSymmetric(horizontal: kWidthPadding);
  }
}
