import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/dashed_border.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../domain/groups/group_model.dart';
import 'create_group_modal_content.dart';

class MyGroupList extends StatelessWidget {
  const MyGroupList({
    super.key,
    required this.groups,
  });

  final List<GroupModel> groups;

  @override
  Widget build(BuildContext context) {
    final itemCount = groups.length + 1;
    return SizedBox(
      height: AppThemeUtil.height(200),
      child: ListView.builder(
        primary: false,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          if (index == 0) {
            return DashedBorder(
              radius: Radius.circular(AppThemeUtil.radius(20)),
              color: kGreenColor30,
              child: Container(
                decoration: BoxDecoration(color: kGreenColor10, borderRadius: BorderRadius.circular(AppThemeUtil.radius(20))),
                height: AppThemeUtil.height(200),
                padding: EdgeInsets.symmetric(horizontal: AppThemeUtil.width(16)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: AppThemeUtil.width(74),
                      height: AppThemeUtil.height(44),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
                        color: kGreenColor5,
                      ),
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: ZSvgIcon(
                          SvgAsset.plus,
                          size: AppThemeUtil.radius(12),
                        ),
                      ),
                    ),
                    const VSpace(height: 12),
                    const Text('Add group').regular().color(kGreenColor).fontSize(12).letterSpacing(-0.2),
                  ],
                ),
              ).onPressed(() {
                AppDialog.popUpModal(
                  context,
                  modalContent: const CreateGroupModalContent(),
                );
              }),
            ).paddingOnly(left: kWidthPadding, right: 12);
          }

          final group = groups[index - 1];
          return GestureDetector(
            onTap: () {
              AppNavigator.pushNamed(context, AppRoute.groupDetailScreen, extra: group);
            },
            child: Stack(
              children: [
                Container(
                  foregroundDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                    gradient: LinearGradient(
                      begin: const Alignment(0.00, -1.00),
                      end: const Alignment(0, 1),
                      colors: [Colors.black.withOpacity(0), Colors.black],
                    ),
                  ),
                  child: NetworkImageView(
                    imageUrl: group.imageUrl,
                    height: AppThemeUtil.height(200),
                    width: AppThemeUtil.width(320),
                    radius: 20,
                  ),
                ).paddingOnly(
                  right: index == (itemCount - 1) ? kWidthPadding : 12,
                ),
                SizedBox(
                  width: AppThemeUtil.width(320),
                  child: Text(group.name)
                      .extraBold()
                      .fontSize(32)
                      .color(kWhiteColor)
                      .textMaxLines(2)
                      .overflowText(TextOverflow.ellipsis)
                      .paddingOnly(bottom: 12, left: 20, right: 20)
                      .alignBottomLeft(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
