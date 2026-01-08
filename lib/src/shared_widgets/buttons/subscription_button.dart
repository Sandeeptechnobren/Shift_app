
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/common.dart';
import '../../../core/constants/text_style.dart';
import '../../../core/routing/app_dialog.dart';
import '../../../core/routing/app_route.dart';
import '../../../core/services/remote_config_service.dart';
import '../../../core/utils/app_theme_util.dart';
import '../../../core/utils/url_launcher_util.dart';
import '../../features/challenges/presentation/screens/view_pricing_screen.dart';
import '../../features/space/domain/packages/package_model.dart';
import 'app_gradient_button.dart';


class SubscriptionButton extends StatelessWidget {
  const SubscriptionButton({
    super.key,
    this.isActiveSubscription = false,
    required this.package,
  });

  final bool isActiveSubscription;
  final PackageModel package;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Subscribe on").bold().fontSize(18).color(kWhiteColor),
        const VSpace(height: 5),
        AppGradientButton(
          onPressed: isActiveSubscription ? null : () async{
            await UrlLauncherUtil().openUrl('https://justgeenclub.com/register');
            // AppNavigator.pushNamed(context, AppRoute.viewPricingScreen, extra: '${RemoteConfigService.getRemoteData.websiteUrl}/subscribe/${userProvider.getUser.id}');
          },
          minWidth: double.infinity,
          textWidget: isActiveSubscription ? const Text("Subscribed").fontSize(18).color(kBarColor) : const Text("justgeenclub.com/register").fontSize(18).color(kBarColor)
          // RichText(
          //   text: TextSpan(
          //     text: isActiveSubscription ? 'Subscribed' : 'View Pricing ',
          //     style: kSemiBoldFontStyle.copyWith(
          //       fontSize: AppThemeUtil.fontSize(18),
          //       color: kBlackColor,
          //     ),
          //     children: isActiveSubscription ? null :  [
          //       TextSpan(
          //         text: '${package.hasDiscount? '' : kPoundsCurrency}${package.getPackageAmount}${package.hasDiscount? '':package.getDurationPrefix}',
          //         style: kSemiBoldFontStyle.copyWith(
          //           fontSize: AppThemeUtil.fontSize(18),
          //           color: package.hasDiscount ? kBlackColor40 : kBlackColor,
          //           decoration: package.hasDiscount ? TextDecoration.lineThrough : TextDecoration.none,
          //         ),
          //       ),
          //       if(package.hasDiscount)TextSpan(
          //         text: '  $kPoundsCurrency${package.getDiscountedAmount}/${package.getDurationPrefix}',
          //         style: kSemiBoldFontStyle.copyWith(
          //           fontSize: AppThemeUtil.fontSize(18),
          //           color: kBlackColor,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),

        ),
      ],
    );
  }
}
