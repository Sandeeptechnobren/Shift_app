
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/services/health_service.dart';


class AndroidHealthPermissionScreen extends StatelessWidget {
  const AndroidHealthPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      bottomNavigationBar: AppBottomNavWrapper(
        child: AppPrimaryButton(
          onPressed: () async{
            if(!(await sl.get<HealthService>().hasPermissions())){
              final authorize = await sl.get<HealthService>().requestAuthorization();
              if(!authorize){
                if(!context.mounted) return;
                AppDialog.showWarningAlert(context, 'Could not verify your google account. Sign in and connect.');
              }
            }

            if(!context.mounted) return;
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
            Container(
              width: double.infinity,
              height: AppThemeUtil.height(179),
              padding: EdgeInsets.all(AppThemeUtil.radius(48)),
              decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
              ),
              child: Image.asset(
                ImageAsset.googleFit,
                height: AppThemeUtil.height(74),
                width: AppThemeUtil.width(100),
              ),
            ),
            const VSpace(height: 32),
            const Text('Allow Google Fit Service to track your physical activity.').extraBold().fontSize(20).color(kWhiteColor),
            const Text('Native Google service tracks physical activity data, like step count, with better accuracy and stability.').regular().fontSize(14).color(kWhiteColor50),
            const VSpace(height: 32),
          ],
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }
}
