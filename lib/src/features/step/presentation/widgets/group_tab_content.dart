import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/src/features/step/presentation/widgets/discoverable_group_loading_effect.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/dashed_border.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../view_models/group_view_model.dart';
import '../widgets/create_group_modal_content.dart';
import '../widgets/group_card.dart';
import '../widgets/my_group_list.dart';
import '../widgets/my_group_loading_effect.dart';
import '../widgets/view_group_modal_content.dart';

class GroupTabContent extends StatefulWidget {
  const GroupTabContent({super.key});

  @override
  State<GroupTabContent> createState() => _GroupTabContentState();
}

class _GroupTabContentState extends State<GroupTabContent> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _fetchData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kPrimaryColor,
      child: BaseView<GroupViewModel>(
          builder: (context, groupConsumer, child) {
            return AppLoadMore(
              isFinish: groupConsumer.isDiscoverableGroupsFinish,
              disableLoadMoreOnHorizontalScroll: true,
              onLoadMore: () async {
                await context.read<GroupViewModel>().fetchDiscoverableGroups(
                  pageNumber: groupConsumer.getDiscoverableGroupMeta.currentPage + 1,
                );
              },
              children: [
                const VSpace(height: 14.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('My Groups').bold().fontSize(16).color(kWhiteColor50),
                    Builder(
                      builder: (context) {
                        if (groupConsumer.getMyGroups.isEmpty) return const SizedBox.shrink();
                        return AppTextButton(
                          onPressed: () {
                            AppNavigator.pushNamed(context, AppRoute.viewAllMyGroupsScreen);
                          },
                          text: 'View all',
                          fontSize: 16,
                          textColor: kWhiteColor,
                        );
                      },
                    ),
                  ],
                ).paddingSymmetric(horizontal: kWidthPadding),
                const VSpace(height: 20.0),

                Builder(builder: (context) {
                  if (groupConsumer.getComponentLoading('myGroups') && groupConsumer.getMyGroups.isEmpty) {
                    return const MyGroupLoadingEffect();
                  }
                  if (groupConsumer.getMyGroups.isEmpty) {
                    return DashedBorder(
                      radius: Radius.circular(AppThemeUtil.radius(20)),
                      color: kGreenColor30,
                      child: Container(
                        decoration: BoxDecoration(color: kGreenColor10, borderRadius: BorderRadius.circular(AppThemeUtil.radius(20))),
                        width: double.infinity,
                        height: AppThemeUtil.height(200),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: AppThemeUtil.width(96),
                              height: AppThemeUtil.height(64),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                                color: kGreenColor5,
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.transparent,
                                child: ZSvgIcon(
                                  SvgAsset.userGroup,
                                  size: AppThemeUtil.radius(32),
                                ),
                              ),
                            ),
                            const VSpace(height: 12),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ZSvgIcon(
                                  SvgAsset.plus,
                                  size: AppThemeUtil.radius(12),
                                  color: kGreenColor,
                                ),
                                const HSpace(width: 8),
                                const Text('Create a group').regular().color(kGreenColor).fontSize(14).letterSpacing(-0.2)
                              ],
                            ),
                          ],
                        ),
                      ).onPressed(() {
                        AppDialog.popUpModal(
                          context,
                          modalContent: const CreateGroupModalContent(),
                        );
                      }),
                    ).paddingSymmetric(horizontal: kWidthPadding);
                  }
                  return MyGroupList(groups: groupConsumer.getMyGroups);
                }),

                const VSpace(height: 32.0),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Discover groups').bold().fontSize(16).color(kWhiteColor50),
                    Builder(builder: (context) {
                      if (groupConsumer.getDiscoverableGroups.isEmpty) return const SizedBox.shrink();
                      return AppTextButton(
                        onPressed: () {
                          AppNavigator.pushNamed(context, AppRoute.viewAllGroupsScreen);
                        },
                        text: 'View all',
                        fontSize: 16,
                        textColor: kWhiteColor,
                      );
                    }),
                  ],
                ).paddingSymmetric(horizontal: kWidthPadding),
                const VSpace(height: 20.0),
                Builder(builder: (context){
                  if (groupConsumer.getComponentLoading('discoverableGroups') && groupConsumer.getDiscoverableGroups.isEmpty) {
                    return const DiscoverableGroupLoadingEffect();
                  }
                  return ListView.builder(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: groupConsumer.getDiscoverableGroups.length,
                    itemBuilder: (context, index) {
                      final group = groupConsumer.getDiscoverableGroups[index];
                      return GroupCard(
                        group: group,
                        onTap: () {
                          AppDialog.popUpModal(
                            context,
                            modalContent: ViewGroupModalContent(group: group),
                          );
                        },
                      ).paddingOnly(bottom: 20);
                    },
                  );
                }).paddingSymmetric(horizontal: kWidthPadding),
              ],
            );
          }
      ),
    );
  }

  Future<void> _fetchData() async {
    context.read<GroupViewModel>().fetchMyGroups();
    await context.read<GroupViewModel>().fetchDiscoverableGroups();
  }
}
