
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/routing/app_navigator.dart';
import '../../../core/utils/app_theme_util.dart';
import '../base/popup_modal_body.dart';
import '../buttons/app_primary_button.dart';
import '../common/v_space.dart';

class ConfettiModalContent extends StatelessWidget {
  const ConfettiModalContent({
    super.key,
    this.title = '',
    this.message,
    this.onButtonPressed,
    this.buttonText,
    this.messageWidget,
    this.icon,
    this.minWidth = 294.0,
  });

  final String title;
  final String? message;
  final void Function()? onButtonPressed;
  final String? buttonText;
  final Widget? messageWidget;
  final Widget? icon;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      alignment: Alignment.center,
      titleWidget: const SizedBox.shrink(),
      actions: [
        AppPrimaryButton(
          onPressed: onButtonPressed?? (){
            AppNavigator.pop(context);
          },
          text: buttonText?? 'Let\'s goo',
          minWidth: minWidth,
        ).alignCenter()
      ],
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon?? Image.asset(
                ImageAsset.medal, fit: BoxFit.contain,
                width: AppThemeUtil.radius(149),
                height: AppThemeUtil.radius(149),
              ),
              const VSpace(height: 32),
              Text(
                title,
              ).extraBold().fontSize(36.0).color(kWhiteColor).letterSpacing(-1.1).alignText(TextAlign.center),
              const VSpace(height: 20),
              Builder(
                builder: (context) {
                  return messageWidget?? Text(message?? '').regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.6)).alignText(TextAlign.center);
                }
              ).paddingOnly(bottom: 32),
            ],
          ),
          Positioned.fill(
            child: Image.asset(AnimationAsset.confetti, fit: BoxFit.cover,),
          ),
        ],
      ),
    );
  }
}
