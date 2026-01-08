import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/features/step/presentation/widgets/group_members_list.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/common/app_list_tile.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/tag_item.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/modals/question_modal_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/domain/models/select_options/dropdown_item_model.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../shared_widgets/forms/app_button_dropdown.dart';
import '../../domain/groups/group_model.dart';

class AboutTabView extends StatefulWidget {
  const AboutTabView({
    super.key,
    required this.group,
  });

  final GroupModel group;

  @override
  State<AboutTabView> createState() => _AboutTabViewState();
}

class _AboutTabViewState extends State<AboutTabView> {

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final user = context.read<UserViewModel>().getUser;
    return ListView(
      shrinkWrap: true,
      children: [
        const VSpace(height: 20),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
          child: Row(
            children: [
              group.creator.hasProfilePhoto ?
              NetworkImageView(
                imageUrl: group.creator.getProfilePhoto,
                radius: 100,
                shape: BoxShape.circle,
                width: AppThemeUtil.radius(48),
                height: AppThemeUtil.radius(48),
              )
              :
              CircleAvatar(
                backgroundColor: kGreenColor5,
                maxRadius: AppThemeUtil.radius(24),
                child: ZSvgIcon(
                  SvgAsset.user,
                  size: AppThemeUtil.radius(24),
                  color: kWhiteColor,
                ),
              ),
              const HSpace(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Group Admin').bold().fontSize(12).color(kWhiteColor50),
                  const VSpace(height: 4),
                  Text(group.getCreatorName).bold().fontSize(20).color(kWhiteColor),
                ],
              )
            ],
          ),
        ),
        const VSpace(height: 20),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Group Name').bold().fontSize(12).color(kWhiteColor50),
              const VSpace(height: 4),
              Text(group.name).bold().fontSize(20).color(kWhiteColor),
            ],
          ),
        ),
        const VSpace(height: 20),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Group Description').bold().fontSize(12).color(kWhiteColor50),
              const VSpace(height: 4),
              Text(group.description ?? "").regular().fontSize(16).color(kWhiteColor),
            ],
          ),
        ),
        // const VSpace(height: 20),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     const Text('Group Requests').bold().fontSize(16).color(kWhiteColor50),
        //     // AppTextButton(
        //     //   onPressed: () {
        //     //     AppNavigator.pushNamed(context, AppRoute.seeAllGroupRequestScreen);
        //     //   },
        //     //   text: 'See all',
        //     // ),
        //   ],
        // ),
        // const VSpace(height: 12),
        // Visibility(
        //   visible: group.isPrivate,
        //   child: Container(
        //     width: double.infinity,
        //     padding: EdgeInsets.all(AppThemeUtil.radius(16)),
        //     decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
        //     child: ListView.builder(
        //       shrinkWrap: true,
        //       primary: false,
        //       itemCount: 3,
        //       itemBuilder: (context, index) {
        //         return Dismissible(
        //           key: Key(index.toString()),
        //           child: AppListTile(
        //             outerPadding: EdgeInsets.all(AppThemeUtil.radius(12)),
        //             decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))),
        //             leading: CircleAvatar(
        //               maxRadius: AppThemeUtil.radius(20),
        //               backgroundColor: kWhiteColor5,
        //               child: ZSvgIcon(
        //                 SvgAsset.user,
        //                 size: AppThemeUtil.radius(20),
        //                 color: kWhiteColor,
        //               ),
        //             ),
        //             title: const Text('Bel_stormzy').regular().fontSize(14).color(kWhiteColor).overflowText(TextOverflow.ellipsis),
        //             trailing: Row(
        //               mainAxisSize: MainAxisSize.min,
        //               children: [
        //                 const TagItem(
        //                   text: 'Accept',
        //                   textColor: kGreenColor,
        //                   borderColor: kGreenColor40,
        //                 ),
        //                 const HSpace(width: 12),
        //                 TagItem(
        //                   padding: EdgeInsets.all(AppThemeUtil.radius(8.5)),
        //                   tagWidget: ZSvgIcon(
        //                     SvgAsset.close,
        //                     size: AppThemeUtil.radius(12),
        //                     color: kError400,
        //                   ),
        //                   borderColor: kError400.withOpacity(0.4),
        //                 ).onPressed(() {
        //                   AppDialog.popUpModal(
        //                     context,
        //                     modalContent: QuestionModalContent(
        //                       hasDangerIcon: true,
        //                       icon: Image.asset(AnimationAsset.delete),
        //                       title: 'Decline Request',
        //                       questionText: 'Are you sure you want to decline this request?',
        //                       onYesPressed: () {},
        //                     ),
        //                   );
        //                 }),
        //               ],
        //             ),
        //           ).paddingOnly(bottom: 10),
        //         );
        //       },
        //     ),
        //   ),
        // ),
        const VSpace(height: 20),
        BaseView<GroupViewModel>(
          builder: (context, groupConsumer, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('Group Members').bold().fontSize(16).color(kWhiteColor50),
                    const HSpace(width: 8),
                    TagItem(
                      text: groupConsumer.getCurrentGroupLeaderboardMembers.length.toString(),
                    ),
                  ],
                ),
                if(groupConsumer.getCurrentGroupMembers.length > 5)AppTextButton(
                  onPressed: () {
                    AppNavigator.pushNamed(context, AppRoute.groupMembersScreen, extra: group.id);
                  },
                  text: 'See all',
                ),
              ],
            );
          }
        ),
        const VSpace(height: 12),
        GroupMembersList(group: group),
        const VSpace(height: 20),
        if(user.id != group.creator.id) ...[
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppThemeUtil.radius(12)),
            decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
            child: AppListTile(
              leading: CircleAvatar(
                maxRadius: AppThemeUtil.radius(20),
                backgroundColor: kWhiteColor5,
                child: ZSvgIcon(
                  SvgAsset.logout,
                  size: AppThemeUtil.radius(20),
                  color: kError500,
                ),
              ),
              title: const Text('Exit group').regular().fontSize(14).color(kError500),
              trailing: ZSvgIcon(
                SvgAsset.altArrowRight,
                size: AppThemeUtil.radius(20),
                color: kError500,
              ),
            ),
          ).onPressed(() async {
            await context.read<GroupViewModel>().leaveGroup(
              context,
              requestBody: {"userId": user.id, "groupId": group.id},
            );
          }),
          const VSpace(height: 32),
        ]
      ],
    ).paddingSymmetric(horizontal: kWidthPadding);
  }
}
