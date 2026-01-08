import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/space/domain/packages/package_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/assets.dart';
import '../../../core/constants/text_style.dart';
import '../../../core/services/remote_config_service.dart';
import '../../../core/utils/app_theme_util.dart';
import '../../../core/utils/url_launcher_util.dart';
import '../../features/auth/presentation/view_models/user_view_model.dart';
import '../../features/space/presentation/view_models/subscription_view_model.dart';
import '../base/popup_modal_body.dart';
import '../common/v_space.dart';
import '../common/zloading.dart';

class SubscriptionModalContent extends StatefulWidget {
  const SubscriptionModalContent({
    super.key,
    this.title = '',
    this.onButtonPressed,
    this.verticalPadding,
    this.buttonText,
  });

  final String title;
  final void Function()? onButtonPressed;
  final double? verticalPadding;
  final String? buttonText;

  @override
  State<SubscriptionModalContent> createState() => _SubscriptionModalContentState();
}

class _SubscriptionModalContentState extends State<SubscriptionModalContent> {
  late PackageModel package;
  @override
  void initState() {
    package = context.read<SubscriptionViewModel>().getFirstPackage;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    // final package = context.read<SubscriptionViewModel>().getPackages.first;
    return PopupModalBody(
      alignment: Alignment.center,
      titleWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VSpace(height: 32.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Subscribe Today",
              )
                  .extraBold()
                  .fontSize(36.0)
                  .color(kWhiteColor)
                  .letterSpacing(-1.1)
                  .alignText(TextAlign.center),
              Container(
                padding: EdgeInsets.all(AppThemeUtil.radius(8)),
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: kGreenColor,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(12)),
                  ),
                ),
                child: Icon(
                  Icons.close,
                  size: AppThemeUtil.radius(24),
                ),
              ).onPressed((){
                AppNavigator.pop(context);
              }),
            ],
          ),
          const VSpace(height: 32.0),
          Stack(
            alignment: Alignment.topCenter,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: AppThemeUtil.height(65) / 1.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color(0xFFFF2E4252),
                      borderRadius:
                          BorderRadius.circular(AppThemeUtil.radius(16))),
                  padding: EdgeInsets.only(
                    top: AppThemeUtil.height(50),
                    left: AppThemeUtil.height(12),
                    right: AppThemeUtil.height(12),
                    bottom: AppThemeUtil.height(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text("Welcome to shift")
                          .extraBold()
                          .fontSize(32.0)
                          .color(kWhiteColor)
                          .alignText(TextAlign.center),
                      const VSpace(height: 12),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                            text: 'Join the walk with ',
                            style: kRegularFontStyle.copyWith(
                              fontSize: AppThemeUtil.fontSize(16.0),
                              color: kWhiteColor50,
                            ),
                            children: [
                              TextSpan(
                                text: "\"JUST GEEN\"",
                                style: kBoldFontStyle.copyWith(
                                  fontSize: AppThemeUtil.fontSize(16.0),
                                  color: kWhiteColor,
                                ),
                              ),
                              TextSpan(
                                text: 'challenge by subscribing below',
                                style: kRegularFontStyle.copyWith(
                                  fontSize: AppThemeUtil.fontSize(16.0),
                                  color: kWhiteColor50,
                                ),
                              ),
                            ]),
                      ),
                      const VSpace(height: 12),
                    ],
                  ),
                ),
              ),
              Container(
                width: AppThemeUtil.width(100),
                height: AppThemeUtil.width(100),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                    side: const BorderSide(
                      color: Color(0xffff2e4252),
                      width: 5,
                    ),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
                  child: Image.asset(
                    ImageAsset.justGeensProfile,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ).paddingSymmetric(horizontal: kWidthPadding),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BaseView<SubscriptionViewModel>(
            builder: (context, subConsumer, child){
              if(subConsumer.getComponentLoading('packages')){
                return const ZLoading(size: 16,);
              }
              return AppGradientButton(
                // text: 'Subscription for ${subConsumer.getFirstPackage.hasDiscount? '' : kPoundsCurrency}${subConsumer.getFirstPackage.getPackageAmount}${subConsumer.getFirstPackage.hasDiscount? '':subConsumer.getFirstPackage.getDurationPrefix}',
                text: "View pricing",
                onPressed: () async{
                  final userProvider = context.read<UserViewModel>();
                  await UrlLauncherUtil().openUrl('${RemoteConfigService.getRemoteData.websiteUrl}/subscribe/${userProvider.getUser.id}');
                },
              );
            }),
          ],
        )
      ],
      child: const Text('')
          .regular()
          .fontSize(16.0)
          .color(kWhiteColor.withOpacity(0.6))
          .alignText(TextAlign.center),
    );
  }
}
