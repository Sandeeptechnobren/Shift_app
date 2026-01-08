import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/assets.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../domain/groups/group_model.dart';
import 'group_avatar.dart';

class ViewGroupModalContent extends StatefulWidget {
  const ViewGroupModalContent({
    super.key,
    required this.group,
  });

  final GroupModel group;

  @override
  State<ViewGroupModalContent> createState() => _ViewGroupModalContentState();
}

class _ViewGroupModalContentState extends State<ViewGroupModalContent> {
  final isLoading = ValueNotifier<bool>(false);
  final isDisabled = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    return PopupModalBody(
      title: group.name,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const VSpace(height: 8),
            NetworkImageView(
              imageUrl: group.imageUrl,
              radius: 16,
              width: double.infinity,
              height: AppThemeUtil.height(360),
            ),
            const VSpace(height: 16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppThemeUtil.radius(16)),
              decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Group Description').bold().fontSize(12).color(kWhiteColor50),
                  const VSpace(height: 8),
                  Text(group.description ?? "").regular().fontSize(16).color(kWhiteColor).textMaxLines(2).overflowText(TextOverflow.ellipsis),
                  const VSpace(height: 8),
                  const Text('See more').regular().fontSize(14).color(kGreenColor).alignCenterRight()
                ],
              ),
            ),
            const VSpace(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const GroupAvatar(),
                Row(
                  children: [
                    ZSvgIcon(
                      group.isPrivate ? SvgAsset.lock : SvgAsset.eye,
                      size: AppThemeUtil.radius(16),
                      color: kWhiteColor,
                    ),
                    const HSpace(width: 8),
                    Text(group.visibility).regular().fontSize(16).color(kWhiteColor),
                  ],
                ),
              ],
            ),
            const VSpace(height: 16),
            ValueListenableBuilder<bool>(
                valueListenable: isLoading,
                builder: (context, isLoadingValue, child) {
                  return ValueListenableBuilder<bool>(
                      valueListenable: isDisabled,
                      builder: (context, isDisabledValue, child) {
                        return AppPrimaryButton(
                          isLoading: isLoadingValue,
                          onPressed: isDisabledValue
                              ? null
                              : () async {
                                  isLoading.value = true;
                                  await context.read<GroupViewModel>().joinGroup(
                                        context,
                                        code: group.inviteCode,
                                      );
                                  isLoading.value = false;
                                  isDisabled.value = true;
                                },
                          text: isDisabledValue ? 'Request Submitted' : 'Join',
                          minWidth: double.infinity,
                        );
                      });
                }),
          ],
        ),
      ),
    );
  }
}
