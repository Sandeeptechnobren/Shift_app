import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/domain/models/select_options/dropdown_item_model.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/common/app_list_tile.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/tag_item.dart';
import 'package:fitness/src/shared_widgets/forms/app_button_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/groups/group_model.dart';

class GroupMembersList extends StatelessWidget {
  const GroupMembersList({
    super.key,
    required this.group,
  });
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
      child: BaseView<GroupViewModel>(
        builder: (context, groupConsumer, child){
          final groupMembers = groupConsumer.getCurrentGroupMembers.take(5).toList();
          return ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: groupMembers.length,
            itemBuilder: (context, index) {
              final member = groupMembers[index];
              return AppListTile(
                outerPadding: EdgeInsets.all(AppThemeUtil.radius(12)),
                decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))),
                leading: member.hasProfilePhoto ?
                NetworkImageView(
                  imageUrl: member.getProfilePhoto,
                  width: AppThemeUtil.radius(40),
                  height: AppThemeUtil.radius(40),
                  shape: BoxShape.circle,
                  radius: 100,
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
                trailing : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (member.isAdmin) const TagItem(
                      text: 'Admin',
                      textColor: kGreenColor,
                      fontSize: 12,
                    ),
                    if(context.read<UserViewModel>().getUser.id == group.creator.id && member.id != group.creator.id) ...[
                      const HSpace(width: 12),
                      AppButtonDropdown(
                        width: 175,
                        offset: const Offset(-162, -8),
                        customButton: ZSvgIcon(
                          SvgAsset.menuDots,
                          size: AppThemeUtil.radius(20),
                          color: kWhiteColor50,
                        ),
                        onChanged: (item) async{
                          if(item?.value == '1'){
                            await context.read<GroupViewModel>().leaveGroup(
                              context,
                              member: member,
                              requestBody: {
                                "userId": member.id,
                                "groupId": group.id
                              },
                            );
                          }
                        },
                        listItems: [
                          DropdownItemModel(value: '1', label: 'Remove'),
                          // if(!member.isAdmin)DropdownItemModel(value: '2', label: 'Make group admin'),
                        ],
                      ),
                    ]
                  ],
                ),
              ).paddingOnly(bottom: 10);
            },
          );
        },
      ),
    );
  }
}
