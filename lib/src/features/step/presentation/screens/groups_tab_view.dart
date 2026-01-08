
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/space/presentation/view_models/subscription_view_model.dart';
import 'package:fitness/src/features/step/presentation/widgets/group_tab_content.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view2.dart';
import '../../../../shared_widgets/buttons/subscription_button.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';

class GroupsTabView extends StatelessWidget {
  const GroupsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView2<UserViewModel, SubscriptionViewModel>(
      builder: (context, userConsumer, subscriptionConsumer, child){
        if(!userConsumer.getUser.hasActiveSubscription){
          return Column(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    const VSpace(height: 20),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                          child: Image.asset(
                            ImageAsset.groupBg,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          width: AppThemeUtil.radius(96),
                          height: AppThemeUtil.radius(96),
                          decoration: const ShapeDecoration(
                            color: kBlackColor25,
                            shape: OvalBorder(
                              side: BorderSide(
                                strokeAlign: BorderSide.strokeAlignOutside,
                                color: kWhiteColor40,
                              ),
                            ),
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            child: ZSvgIcon(
                              SvgAsset.lockKeyHole,
                              size: AppThemeUtil.radius(32),
                              color: kWhiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const VSpace(height: 24),
                    const Text('Compete with Friends').extraBold().fontSize(32).color(kWhiteColor).alignText(TextAlign.center),
                    const VSpace(height: 10),
                    const Text('It\'s no fun working out alone, add friends, join communities and get competitive ').regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),
                    const VSpace(height: 32),
                  ],
                ),
              ).expanded(),
              // SubscriptionButton(
              //   package: subscriptionConsumer.getFirstPackage,
              // ),
            ],
          ).paddingOnly(left: kWidthPadding, right: kWidthPadding, bottom: 10);
        }

        return const GroupTabContent();
      },
    );
  }
}
