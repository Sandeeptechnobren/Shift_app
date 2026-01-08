
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/permission_util.dart';
import '../widgets/permission_item.dart';


class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      bottomNavigationBar: AppBottomNavWrapper(
        child: AppPrimaryButton(
          onPressed: () async{
            await PermissionUtil.getMotionPermission();

            if(!context.mounted) return;

            // if(HelperUtil.isAndroid){
            //   AppNavigator.pushReplacementNamed(context, AppRoute.healthConnectPermissionScreen);
            //   return;
            // }

            AppNavigator.pushReplacementNamed(context, AppRoute.onboardingScreen);
          },
          text: 'Continue',
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VSpace(height: 32),
            const Text('Tracking steps with your phone').extraBold().fontSize(32).color(kWhiteColor),
            const VSpace(height: 32),
            PermissionItem(
              title: 'Record Steps',
              description: 'Follow your steps, distance, and energy burned.',
              assetImage: SvgAsset.running,
            ),
            const VSpace(height: 32),
            PermissionItem(
              title: 'Track Workouts',
              description: 'Log activities like walking, yoga, weight lifting, and more.',
              assetImage: SvgAsset.dumbell60,
            ),
            const VSpace(height: 32),
            PermissionItem(
              title: 'Be Social',
              description: 'Stay motivated by competing and interacting with friends and family.',
              assetImage: SvgAsset.cup60,
            ),
            const VSpace(height: 32),
            const Text('Permissions').extraBold().fontSize(32).color(kWhiteColor70),
            const Text('Connect your phone with the Walkclub app to track metrics and enable features that help you meet your goals.').regular().fontSize(14).color(kWhiteColor50),
            const VSpace(height: 32),
            const Text('How It Works').extraBold().fontSize(32).color(kWhiteColor70),
            const Text('After you grant the Walkclub app permission to read data from your phone, it will collect your basic activity data including steps taken. Data provided will be used to personalize and improve products and services. Usage data is collected for troubleshooting and to improve products.').regular().fontSize(14).color(kWhiteColor50),
            const VSpace(height: 32),
            const Text('Managing Data').extraBold().fontSize(32).color(kWhiteColor70),
            const Text('You can disconnect your phone from Shift, download your Shift data, or delete it in Shift settings When you disconnect your phone from Shift, the Shift app will no longer read new basic activity data from your phone. Existing data in the Shift app won\'t affected.').regular().fontSize(14).color(kWhiteColor50),
            const VSpace(height: 32),
          ],
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }
}
