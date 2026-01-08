import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/step/domain/groups/group_model.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import 'group_avatar.dart';

class GroupCard extends StatelessWidget {
  const GroupCard({
    super.key,
    required this.onTap,
    required this.group,
    this.myGroups = false,
  });

  final void Function() onTap;
  final GroupModel group;
  final bool myGroups;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(20))),
      child: Column(
        children: [
          NetworkImageView(
            imageUrl: group.imageUrl,
            width: double.infinity,
            height: AppThemeUtil.height(200),
            radius: 20,
          ).onPressed(onTap),
          const VSpace(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(group.name).extraBold().fontSize(24).color(kWhiteColor).flexible(),
              BaseView<GroupViewModel>(builder: (context, consumer, child) {
                return GroupAvatar(
                  itemCount: consumer.getCurrentGroupLeaderboardMembers.length,
                  counterText: '+${HelperUtil.formatNumber(consumer.getCurrentGroupLeaderboardMembers.length)}',
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
