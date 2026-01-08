import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/url_launcher_util.dart';
import 'package:fitness/src/features/space/presentation/widgets/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/services/app_version_service.dart';
import '../../../../../core/services/git_it_service_locator.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/utils/share_link_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';
import '../view_models/steps_view_model.dart';
import '../widgets/goals_card.dart';
import '../widgets/sprint_card.dart';

class HomeTabView extends StatefulWidget {
  const HomeTabView({super.key});

  @override
  State<HomeTabView> createState() => _HomeTabViewState();
}

class _HomeTabViewState extends State<HomeTabView> {
  final filter = ValueNotifier<String>('Today');
  final appVersion = ValueNotifier<Map<String, dynamic>>({});

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForAppUpdate();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kPrimaryColor,
      padding: EdgeInsets.symmetric(
          horizontal: AppThemeUtil.width(kWidthPadding)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const VSpace(height: 20.0),
            ValueListenableBuilder<Map<String, dynamic>>(
              valueListenable: appVersion,
              builder: (context, appVersionValue, child) {
                if (!(appVersionValue['canUpdate'] ?? false))
                  return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(AppThemeUtil.radius(12)),
                  decoration: BoxDecoration(
                    color: kPrimary100,
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(8)),
                  ),
                  child: Text(
                      'There is a new update. New version ${appVersionValue['storeVersion'] ??
                          ''}').semiBold().fontSize(14)
                      .color(kWhiteColor)
                      .alignText(TextAlign.center),
                ).onPressed(() async {
                  await UrlLauncherUtil().openUrl(
                      appVersionValue['storeLink'] ?? '');
                }).paddingOnly(bottom: 10);
              },
            ),
            const VSpace(height: 20.0),
            if(context
                .read<UserViewModel>()
                .getUser
                .firstname == null || context
                .read<UserViewModel>()
                .getUser
                .lastname == null)...[
              ProfileTab(
                text: 'Complete your profile',
                icon: Image.asset(
                  AnimationAsset.completeProfile,
                  width: AppThemeUtil.radius(30),
                  height: AppThemeUtil.radius(30.12),
                  fit: BoxFit.cover,
                ),
                iconColor: const Color(0xffF3817E),
                trailingIconColor: const Color(0xffF3817E),
                cardColor: const Color(0xffF3817E),
                onTap: () async {
                  AppNavigator.pushNamed(
                      context, AppRoute.profileDetailsScreen);
                },
              )
            ],
            const VSpace(height: 16.0),
            BaseView<StepsViewModel>(
              builder: (context, stepConsumer, child) {
                if (stepConsumer.getStepCountAvailability.isEmpty)
                  return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: AppThemeUtil.height(20)),
                  padding: EdgeInsets.all(AppThemeUtil.radius(12)),
                  decoration: BoxDecoration(
                    color: kPrimary100,
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(8)),
                  ),
                  child: Text(stepConsumer.getStepCountAvailability).semiBold()
                      .fontSize(14).color(kWhiteColor)
                      .alignText(TextAlign.center),
                );
              },
            ),
            GoalsCard(),
            const VSpace(height: 32.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // AppButtonDropdown(
                //   customButton: ValueListenableBuilder<String>(
                //     valueListenable: filter,
                //     builder: (context, filterValue, child) {
                //       return Container(
                //         padding: EdgeInsets.only(
                //           left: AppThemeUtil.width(12),
                //           right: AppThemeUtil.width(8),
                //           top: AppThemeUtil.height(8),
                //           bottom: AppThemeUtil.height(8),
                //         ),
                //         decoration: BoxDecoration(
                //             color: kWhiteColor.withOpacity(0.05),
                //             borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                //         ),
                //         child: Row(
                //           children: [
                //             ZSvgIcon(
                //               SvgAsset.calendar,
                //               size: AppThemeUtil.radius(24),
                //               color: kWhiteColor,
                //             ),
                //             const HSpace(width: 10),
                //             Text(filterValue).medium().color(kWhiteColor).fontSize(16.0),
                //             const HSpace(width: 10),
                //             ZSvgIcon(
                //               SvgAsset.altArrowDown,
                //               size: AppThemeUtil.radius(24),
                //               color: kWhiteColor,
                //             ),
                //           ],
                //         ),
                //       );
                //     }
                //   ),
                //   onChanged: (item){
                //     filter.value = item?.label?? '';
                //   },
                //   listItems: [
                //     DropdownItemModel(value: 'today', label: 'Today'),
                //     DropdownItemModel(value: 'yesterday', label: 'Yesterday'),
                //     DropdownItemModel(value: 'week', label: 'Week'),
                //     DropdownItemModel(value: 'month', label: 'Month'),
                //   ],
                // ),

                BaseView<UserViewModel>(
                    builder: (context, userConsumer, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          userConsumer.getComponentLoading('referralLink') ?
                          const ZLoading(size: 16, color: kGreenColor,)
                              :
                          Icon(
                            Icons.add,
                            size: AppThemeUtil.radius(24.0),
                            color: kGreenColor,
                          ),
                          const HSpace(width: 4.0),
                          const Text('Add new friend').semiBold().color(
                              kGreenColor).fontSize(16.0)
                        ],
                      ).onPressed(() async {
                        if (userConsumer.getComponentLoading('referralLink'))
                          return;

                        if (userConsumer.getUser.getReferralUrl.isNotEmpty) {
                          await ShareLinkUtil().shareTextToSocial(
                            context,
                            text: userConsumer.getUser.getReferralUrl,
                          );
                          return;
                        }
                        if (!context.mounted) return;
                        await context.read<UserViewModel>().fetchReferralLink(
                            context);
                      });
                    }
                ),
              ],
            ),
            const VSpace(height: 20.0),

            BaseView<StepsViewModel>(
              builder: (context, stepConsumer, child) {
                return ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  itemCount: stepConsumer.getFriends.length,
                  itemBuilder: (context, index) {
                    final friend = stepConsumer.getFriends[index];
                    return SprintCard(
                      position: index + 1,
                      friend: friend,
                    ).onPressed(() {
                      if (friend.username == context
                          .read<UserViewModel>()
                          .getUser
                          .username) return;
                      AppNavigator.pushNamed(
                          context, AppRoute.statisticsScreen, extra: {
                        'friendId': friend.id,
                        'remove': true,
                      });
                    }).paddingOnly(bottom: 8);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }


  void _checkForAppUpdate() async {
    if (!mounted) return;
    final status = await sl.get<AppVersionService>().getAppVersionStatus();
    if (status != null && status.canUpdate) {
      appVersion.value = {
        'canUpdate': status.canUpdate,
        'storeVersion': status.storeVersion,
        'storeLink': status.appStoreLink,
      };
    }
  }

}
