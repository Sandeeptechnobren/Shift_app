import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/utils/app_theme_util.dart';

class WorkoutActions extends StatelessWidget {
  const WorkoutActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppThemeUtil.height(40),
      padding: EdgeInsets.only(top: AppThemeUtil.height(4), left: AppThemeUtil.width(4), right: AppThemeUtil.width(12), bottom: AppThemeUtil.height(4)),
      decoration: ShapeDecoration(
        color: kWhiteColor.withOpacity(0.10000000149011612),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: AppThemeUtil.width(1),
            color: kWhiteColor.withOpacity(0.10000000149011612),
          ),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(ImageAsset.justGeensProfile),
            backgroundColor: Colors.transparent,
          ),
          const Text("Chat with Gina").bold().fontSize(14).letterSpacing(-0.15).color(kGreenColor),
        ],
      ),
    ).paddingOnly(bottom: 2).onPressed((){
      AppNavigator.pushNamed(context, AppRoute.chatGina);
    });
  }
}
