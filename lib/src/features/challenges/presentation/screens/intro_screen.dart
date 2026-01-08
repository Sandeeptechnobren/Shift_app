import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/common.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final challenge = context.read<ChallengeViewModel>().getChallenges.first;
    final user = context.read<UserViewModel>().getUser;
    return SingleChildScrollView(
      child: (user.hasActiveSubscription != true) ? Column(
        children: [
          const VSpace(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                child: Image.asset(
                  ImageAsset.challenge,
                  fit: BoxFit.cover,
                ),
              ),
              if(challenge.locked) Container(
                width: AppThemeUtil.radius(96),
                height: AppThemeUtil.radius(96),
                decoration: const ShapeDecoration(
                  color: kBlackColor25,
                  shape: OvalBorder(
                    side: BorderSide(
                      strokeAlign: BorderSide.strokeAlignOutside,
                      color: kWhiteColor40,
                    ),
                  ),
                ),
                child: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  child: ZSvgIcon(
                    SvgAsset.lockKeyHole,
                    size: AppThemeUtil.radius(32),
                    color: kWhiteColor,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppThemeUtil.width(24),
                  vertical: AppThemeUtil.height(12),
                ),
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: kBlackColor30,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      width: 1,
                      color: kWhiteColor20,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    ZSvgIcon(
                      SvgAsset.calendar,
                      size: AppThemeUtil.radius(24),
                    ),
                    const HSpace(width: 10),
                    Text(DateTime.parse(challenge.startDate).format('dd MMMM, yyyy')).extraBold().fontSize(24).color(kWhiteColor),
                  ],
                ),
              ).position(bottom: 18),
            ],
          ),
          const VSpace(height: 24),
          Text(challenge.title).extraBold().fontSize(32).color(kWhiteColor).alignText(TextAlign.center),
          const VSpace(height: 10),
          Text(challenge.description).regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),
          const VSpace(height: 32),
        ],
      ) : Column(
        children: [
          const VSpace(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                child: Image.asset(
                  ImageAsset.challengePaid,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppThemeUtil.width(64),
                  vertical: AppThemeUtil.height(12),
                ),
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: kBlackColor30,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      width: 1,
                      color: kWhiteColor20,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    ZSvgIcon(
                      SvgAsset.crown,
                      size: AppThemeUtil.radius(24),
                    ),
                    const HSpace(width: 10),
                    const Text("You’ve Subscribed").extraBold().fontSize(24).color(kWhiteColor),
                  ],
                ),
              ).position(bottom: 18),
              Positioned.fill(
                child: Image.asset(AnimationAsset.confetti, fit: BoxFit.cover,),
              ),
            ],
          ),
          const VSpace(height: 24),
          Text("Congratulations, ${user.username}").extraBold().fontSize(32).color(kWhiteColor).alignText(TextAlign.center),
          const VSpace(height: 10),
          Text("You've successfully subscribed to Walk With Just Geen 2024. This section will be open on ${DateTime.parse(challenge.startDate).format('dd MMMM, yyyy')} when the challenge starts!").regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),

          const VSpace(height: 32),
        //   DateTime.parse(challenge.startDate).format('dd MMMM, yyyy')
        ],
      ),
    ).paddingSymmetric(horizontal: kWidthPadding);
  }
}
