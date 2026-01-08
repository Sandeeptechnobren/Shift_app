
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/routing/app_navigator.dart';
import '../../../core/utils/app_theme_util.dart';
import '../base/popup_modal_body.dart';
import '../buttons/app_primary_button.dart';
import '../common/v_space.dart';

class SuccessModalContent extends StatelessWidget {
  const SuccessModalContent({
    super.key,
    this.title = '',
    required this.message,
    this.onButtonPressed,
    this.verticalPadding,
    this.buttonText,
  });

  final String title;
  final String message;
  final void Function()? onButtonPressed;
  final double? verticalPadding;
  final String? buttonText;

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      alignment: Alignment.center,
      titleWidget: Column(
        children: [
          const VSpace(height: 32.0),
          Image.asset(
            AnimationAsset.success,
            width: AppThemeUtil.radius(200.0),
            height: AppThemeUtil.radius(200.0),
          ),
          if(title.isNotEmpty) ...[
            const VSpace(height: 16.0),
            Text(
              title,
            ).extraBold().fontSize(36.0).color(kWhiteColor).letterSpacing(-1.1).alignText(TextAlign.center),
          ]
        ],
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppPrimaryButton(
              onPressed: onButtonPressed?? (){
                AppNavigator.pop(context);
              },
              text: buttonText?? 'Let\'s goo',
            ),
          ],
        )
      ],
      child: message.isEmpty? const SizedBox.shrink() : Text(message).regular().fontSize(16.0).color(kWhiteColor.withOpacity(0.6)).alignText(TextAlign.center).paddingOnly(bottom: 32),
    );
  }
}
