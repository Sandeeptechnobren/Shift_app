
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/modals/question_modal_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/utils/url_launcher_util.dart';
import '../../../../shared_widgets/base/nav_header.dart';
import '../../../../shared_widgets/common/network_image_view.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../widgets/profile_tab.dart';


class SpaceScreen extends StatefulWidget {
  const SpaceScreen({super.key});

  @override
  State<SpaceScreen> createState() => _SpaceScreenState();
}

class _SpaceScreenState extends State<SpaceScreen> {

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      bottomNavigationBar: AppBottomNavWrapper(
        child: const Text("version 1.1.3").fontSize(14).color(kWhiteColor).alignText(TextAlign.center),
      ),
      child: Column(
        children: [
          const NavHeader(
            title: 'Space',
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const VSpace(height: 20),
                Container(
                  padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                  decoration: BoxDecoration(
                    color: kPrimary300,
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                  ),
                  child: BaseView<UserViewModel>(
                    builder: (context, userConsumer, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              userConsumer.getUser.hasProfilePhoto ? NetworkImageView(
                                imageUrl: userConsumer.getUser.imagePath?? '',
                                width: AppThemeUtil.radius(80),
                                height: AppThemeUtil.radius(80),
                                radius: 100.0,
                                shape: BoxShape.circle,
                              ) :
                              CircleAvatar(
                                maxRadius: AppThemeUtil.radius(40),
                                backgroundColor: kWhiteColor.withOpacity(0.1),
                                child: CircleAvatar(
                                  maxRadius: AppThemeUtil.radius(39),
                                  backgroundColor: const Color(0xFF445563),
                                  child: ZSvgIcon(
                                    SvgAsset.user,
                                    size: AppThemeUtil.radius(32.0),
                                  ),
                                ),
                              ),
                              const HSpace(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userConsumer.getUser.username).extraBold().fontSize(20).color(kWhiteColor),
                                  const VSpace(height: 4.0),
                                  Text(userConsumer.getUser.email).regular().fontSize(14).color(kWhiteColor50),

                                  if(userConsumer.getUser.hasCountry) ...[
                                    const VSpace(height: 4.0),
                                    Row(
                                      children: [
                                        NetworkImageView(
                                          imageUrl: userConsumer.getUser.getCountryImageUrl,
                                          shape: BoxShape.circle,
                                          width: AppThemeUtil.radius(14),
                                          height: AppThemeUtil.radius(14),
                                          radius: 100,
                                        ),
                                        const HSpace(width: 4),
                                        Text(userConsumer.getUser.country?.name?? 'Ghana').regular().fontSize(14).color(kWhiteColor50),
                                      ],
                                    ),
                                  ],
                                ],
                              ).flexible(),
                            ],
                          ).flexible(),
                          const HSpace(width: 12),
                          ZSvgIcon(
                            SvgAsset.altArrowRight,
                            size: AppThemeUtil.radius(24),
                            color: kWhiteColor.withOpacity(0.2),
                          ),
                        ],
                      ).onPressed(() {
                        AppNavigator.pushNamed(context, AppRoute.profileDetailsScreen);
                      });
                    }
                  ),
                ),
                const VSpace(height: 20),
                Container(
                  padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                  decoration: BoxDecoration(
                    color: kWhiteColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                    border: Border.all(color: kWhiteColor.withOpacity(0.08)),
                  ),
                  child: Column(
                      children: [
                        ProfileTab(
                          text: 'Sync wearables',
                          svgName: SvgAsset.watchSquare,
                          onTap: (){
                            AppNavigator.pushNamed(context, AppRoute.wearableScreen);
                          },
                        ),
                        // const VSpace(height: 16),
                        // ProfileTab(
                        //   text: 'Subscription',
                        //   svgName: SvgAsset.card,
                        //   onTap: (){
                        //     AppNavigator.pushNamed(context, AppRoute.subscriptionScreen);
                        //   },
                        // ),
                        const VSpace(height: 16),
                        ProfileTab(
                          text: 'Workout settings',
                          svgName: SvgAsset.dumbellOutline,
                          onTap: (){
                            AppNavigator.pushNamed(context, AppRoute.workoutSetting);
                          },
                        ),
                        const VSpace(height: 16),
                        ProfileTab(
                          text: 'Privacy Policy',
                          svgName: SvgAsset.shieldWarningOutline,
                          onTap: () async{
                            await UrlLauncherUtil().openUrl('https://walkclub.site/policies');
                          },
                        ),
                        const VSpace(height: 16),
                        ProfileTab(
                          text: 'Contact Us',
                          svgName: SvgAsset.support,
                          iconColor: kWhiteColor30,
                          onTap: () async{
                            await UrlLauncherUtil().openWhatsapp();
                          },
                        ),
                        const VSpace(height: 16),
                        ProfileTab(
                          text: 'Sign Out',
                          svgName: SvgAsset.power,
                          onTap: () async{
                            await context.read<UserViewModel>().signOut(context);
                          },
                        ),
                      ],
                    )
                ),
                const VSpace(height: 20),
                Container(
                  padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                  decoration: BoxDecoration(
                    color: kWhiteColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                    border: Border.all(color: kWhiteColor.withOpacity(0.08)),
                  ),
                  child: Column(
                    children: [
                      ProfileTab(
                        text: 'Delete Account',
                        svgName: SvgAsset.trash,
                        iconColor: kError500,
                        textColor: kError500,
                        onTap: (){
                          AppDialog.popUpModal(
                            context,
                            modalContent: QuestionModalContent(
                              hasDangerIcon: true,
                              icon: Image.asset(AnimationAsset.delete),
                              title: 'Delete Account',
                              questionText: 'Are you sure you want to delete this account?',
                              onYesPressed: () async{
                                AppNavigator.pop(context);
                                await context.read<UserViewModel>().signOut(context);
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ).paddingSymmetric(horizontal: kWidthPadding).expanded(),
        ],
      ),
    );
  }
}
