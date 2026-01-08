import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/assets.dart';
import '../../../core/constants/colors.dart';
import '../../../core/routing/app_navigator.dart';
import '../../../core/utils/app_theme_util.dart';
import '../base/popup_modal_body.dart';
import '../buttons/app_primary_button.dart';
import '../common/h_space.dart';
import '../common/v_space.dart';

class NewQuestionModalContent extends StatelessWidget {
  const NewQuestionModalContent({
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
      titleWidget: Padding(
        padding: const EdgeInsets.only(top: 16.0,left: 20.0,right: 20),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            // Main rounded container
            Container(
              margin: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.08),
              padding: EdgeInsets.symmetric(
                vertical: 16,
                horizontal: MediaQuery.of(context).size.width * 0.06,
              ),
              decoration: ShapeDecoration(
                color: kWhiteColor.withOpacity(0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(title)
                      .extraBold()
                      .fontSize(32.0)
                      .color(kWhiteColor)
                      .alignText(TextAlign.center)
                      .paddingOnly(top: AppThemeUtil.height(32)),
                  const VSpace(height: 12.0),
                  Text(questionText)
                      .regular()
                      .fontSize(16.0)
                      .color(kWhiteColor.withOpacity(0.6))
                      .alignText(TextAlign.center)
                      .paddingOnly(bottom: 8),
                ],
              ),
            ),

            // Avatar image on top
            Positioned(
              top: 0,
              child: CircleAvatar(
                radius: AppThemeUtil.radius(50),
                backgroundColor: kWhiteColor,
                child: CircleAvatar(
                  radius: AppThemeUtil.radius(46),
                    backgroundImage: AssetImage(ImageAsset.justGeensProfile),
                ),
              ),
            ),
          ],
        ),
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
      child: SizedBox(),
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
          color: Colors.transparent,
          textColor: kGreenColor,
        ).flexible(),
        const HSpace(width: 16.0),
        AppPrimaryButton(
          onPressed: onYesPressed,
          text: 'Yes',
          color: kGreenColor,
          textColor: kBlackColor,
        ).flexible(),
      ],
    );
  }
}

