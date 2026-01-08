import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/routing/app_navigator.dart';
import '../../../core/utils/app_theme_util.dart';
import '../base/popup_modal_body.dart';
import '../buttons/app_primary_button.dart';
import '../common/h_space.dart';
import '../common/svg_icon.dart';
import '../common/v_space.dart';

class QuestionModalContent extends StatelessWidget {
  const QuestionModalContent({
    super.key,
    this.title = '',
    required this.questionText,
    required this.onYesPressed,
    this.onNoPressed,
    this.hasDangerIcon = false,
    this.reverseYesNo = false,
    this.color,
    this.borderColor,
    this.icon,
  });

  final String title;
  final String questionText;
  final void Function() onYesPressed;
  final void Function()? onNoPressed;
  final bool hasDangerIcon;
  final bool reverseYesNo;
  final Color? color;
  final Color? borderColor;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      alignment: Alignment.center,
      titleWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if(hasDangerIcon) ...[
            const VSpace(height: 32.0),
            Container(
              width: double.infinity,
              height: AppThemeUtil.height(157.0),
              padding: EdgeInsets.symmetric(vertical: AppThemeUtil.height(24)),
              margin: EdgeInsets.symmetric(horizontal: AppThemeUtil.width(kWidthPadding)),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                color: kWhiteColor.withOpacity(0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
                ),
              ),
              child: icon ?? ZSvgIcon(
                'notification_alrt.svg',
                size: AppThemeUtil.radius(24.0),
                color: AppThemeUtil.getThemeColor(kWhiteColor),
              ),
            ),
          ],
          Text(
            title,
          ).extraBold().fontSize(32.0).color(kWhiteColor).alignText(TextAlign.center).paddingOnly(top: 32.0),
        ],
      ),
      actions: [
        ActionButtons(
          onYesPressed: onYesPressed,
          onNoPressed: onNoPressed,
          reverseYesNo: reverseYesNo,
          color: color,
          borderColor: borderColor,
        ),
      ],
      child: Text(questionText).regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.6)).alignText(TextAlign.center).paddingOnly(bottom: 8),
    );
  }
}


class ActionButtons extends StatelessWidget {
  const ActionButtons({
    super.key,
    required this.onYesPressed,
    this.onNoPressed,
    required this.reverseYesNo,
    this.color,
    this.borderColor,
  });


  final void Function() onYesPressed;
  final void Function()? onNoPressed;
  final bool reverseYesNo;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return reverseYesNo? Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppPrimaryButton(
          onPressed: onYesPressed,
          text: 'Yes',
          color: kWhiteColor.withOpacity(0.05),
          textColor: kGreenColor,
          borderColor: kGreenColor.withOpacity(0.4),
        ).flexible(),
        const HSpace(width: 16.0),
        AppPrimaryButton(
          onPressed: onNoPressed?? (){
            AppNavigator.pop(context);
          },
          text: 'Nope',
        ).flexible(),
      ],
    ) : Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppPrimaryButton(
          onPressed: onNoPressed?? (){
            AppNavigator.pop(context);
          },
          text: 'Nope',
        ).flexible(),
        const HSpace(width: 16.0),
        AppPrimaryButton(
          onPressed: onYesPressed,
          text: 'Yes',
          color: kWhiteColor.withOpacity(0.05),
          textColor: kGreenColor,
          borderColor: kGreenColor.withOpacity(0.4),
        ).flexible(),
      ],
    );
  }
}

