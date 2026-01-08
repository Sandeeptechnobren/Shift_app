
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/services/remote_config_service.dart';
import 'package:flutter/material.dart';

import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../shared_widgets/common/v_space.dart';

class EndChallengeConfettiModalContent extends StatelessWidget {
  const EndChallengeConfettiModalContent({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      alignment: Alignment.center,
      titleWidget: const SizedBox.shrink(),
      actions: [
        AppPrimaryButton(
          onPressed: () => AppNavigator.pop(context),
          text: 'Okayy',
          minWidth: double.infinity,
        ).alignCenter()
      ],
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                ImageAsset.endChallenge, fit: BoxFit.cover,
                width: AppThemeUtil.radius(149),
                height: AppThemeUtil.radius(149),
              ),
              const VSpace(height: 56),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2E4252),
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
                ),
                padding: EdgeInsets.only(
                  left: AppThemeUtil.radius(12),
                  right: AppThemeUtil.radius(12),
                  bottom: AppThemeUtil.radius(12),
                  top: AppThemeUtil.radius(48),
                ),
                child: Column(
                  children: [
                    const Text('Slaayyyy').extraBold().fontSize(36).color(kWhiteColor),
                    Text(RemoteConfigService.getRemoteData.ginaMessage).regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),
                  ],
                ),
              ).paddingOnly(bottom: 32),
            ],
          ),
          ClipRRect(
            child: CircleAvatar(
              backgroundColor: const Color(0xFF2E4252),
              maxRadius: AppThemeUtil.radius(50),
              child: CircleAvatar(
                maxRadius: AppThemeUtil.radius(45),
                backgroundImage: AssetImage(ImageAsset.gina),
              ),
            ),
          ).paddingOnly(bottom: 56),

          Positioned.fill(
            child: Image.asset(AnimationAsset.confetti, fit: BoxFit.cover,),
          ),
        ],
      ),
    );
  }
}
