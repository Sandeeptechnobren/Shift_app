import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/common/app_load_more.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/tag_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/app_list_tile.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class GroupMembersScreen extends StatefulWidget {
  const GroupMembersScreen({super.key, required this.groupId});
  final String groupId;
  @override
  State<GroupMembersScreen> createState() => _GroupMembersScreenState();
}

class _GroupMembersScreenState extends State<GroupMembersScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView<GroupViewModel>(
      builder: (context, consumer, child) => AppScreenScaffold(
        title: 'Group Members',
        // appBarActions: [
        //   const TagItem(
        //     text: '300',
        //     textColor: kWhiteColor,
        //   ).paddingOnly(right: kWidthPadding),
        // ],
        child: AppLoadMore(
          isFinish: consumer.isGroupMembersFinish,
          onLoadMore: () async => await _fetchGroupMembers(consumer.getGroupMembersMeta.currentPage + 1),
          children: [
            ListView.builder(
              shrinkWrap: true,
              primary: false,
              padding: EdgeInsets.only(
                top: AppThemeUtil.height(18),
                left: AppThemeUtil.width(kWidthPadding),
                right: AppThemeUtil.width(kWidthPadding),
                bottom: AppThemeUtil.height(kWidthPadding),
              ),
              itemCount: consumer.getCurrentGroupMembers.length,
              itemBuilder: (context, index) {
                final member = consumer.getCurrentGroupMembers[index];
                return AppListTile(
                  outerPadding: EdgeInsets.all(AppThemeUtil.radius(12)),
                  decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))),
                  leading: member.hasProfilePhoto ?
                  NetworkImageView(
                    imageUrl: member.getProfilePhoto,
                    width: AppThemeUtil.radius(40),
                    height: AppThemeUtil.radius(40),
                    radius: 100,
                    shape: BoxShape.circle,
                  )
                  :
                  CircleAvatar(
                    maxRadius: AppThemeUtil.radius(20),
                    backgroundColor: kWhiteColor5,
                    child: ZSvgIcon(
                      SvgAsset.user,
                      size: AppThemeUtil.radius(20),
                      color: kWhiteColor,
                    ),
                  ),
                  title: Text(member.username).regular().fontSize(14).color(kWhiteColor).overflowText(TextOverflow.ellipsis),
                ).paddingOnly(bottom: 10);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _fetchGroupMembers([int pageNumber = 1]) {
    return context.read<GroupViewModel>().getGroupMembersWith(
      filterOnlyGroupMembers: true,
      groupId: widget.groupId,
      pageNumber: pageNumber,
    );
  }
}
