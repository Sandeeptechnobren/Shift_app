import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/shimmer_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/v_space.dart';

class DiscoverableGroupLoadingEffect extends StatelessWidget {
  const DiscoverableGroupLoadingEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(
            color: kWhiteColor5,
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
          ),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: kDisabledColor,
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                ),
                width: double.infinity,
                height: AppThemeUtil.height(200),
              ).applyShimmer(),
              const VSpace(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: AppThemeUtil.height(30),
                    width: AppThemeUtil.width(100),
                    decoration: BoxDecoration(
                      color: kDisabledColor,
                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(8))
                    ),
                  ).applyShimmer(),
                  Container(
                    height: AppThemeUtil.height(40),
                    width: AppThemeUtil.width(110),
                    decoration: BoxDecoration(
                        color: kDisabledColor,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                    ),
                  ).applyShimmer().flexible(),
                ],
              ),
            ],
          ),
        ).paddingOnly(bottom: 20);
      },
    );
  }
}
