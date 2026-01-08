import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/tag_item.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/app_list_tile.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/modals/question_modal_content.dart';


class SeeAllGroupRequestScreen extends StatelessWidget {
  const SeeAllGroupRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Group Requests',
      child: ListView.builder(
        padding: EdgeInsets.only(
          top: AppThemeUtil.height(18),
          left: AppThemeUtil.width(kWidthPadding),
          right: AppThemeUtil.width(kWidthPadding),
          bottom: AppThemeUtil.height(kWidthPadding),
        ),
        itemCount: 10,
        itemBuilder: (context, index){
          return AppListTile(
            outerPadding: EdgeInsets.all(AppThemeUtil.radius(12)),
            decoration: BoxDecoration(
                color: kWhiteColor5,
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
            ),
            leading: CircleAvatar(
              maxRadius: AppThemeUtil.radius(20),
              backgroundColor: kWhiteColor5,
              child: ZSvgIcon(
                SvgAsset.user,
                size: AppThemeUtil.radius(20),
                color: kWhiteColor,
              ),
            ),
            title: const Text('Bel_stormzy').regular().fontSize(14).color(kWhiteColor).overflowText(TextOverflow.ellipsis),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const TagItem(
                  text: 'Accept',
                  textColor: kGreenColor,
                  borderColor: kGreenColor40,
                ),
                const HSpace(width: 12),
                TagItem(
                  padding: EdgeInsets.all(AppThemeUtil.radius(8.5)),
                  tagWidget: ZSvgIcon(
                    SvgAsset.close,
                    size: AppThemeUtil.radius(12),
                    color: kError400,
                  ),
                  borderColor: kError400.withOpacity(0.4),
                ).onPressed((){
                  AppDialog.popUpModal(
                    context,
                    modalContent: QuestionModalContent(
                      hasDangerIcon: true,
                      icon: Image.asset(AnimationAsset.delete),
                      title: 'Decline Request',
                      questionText: 'Are you sure you want to decline this request?',
                      onYesPressed: (){},
                    ),
                  );
                }),
              ],
            ),
          ).paddingOnly(bottom: 10);
        },
      ),
    );
  }
}
