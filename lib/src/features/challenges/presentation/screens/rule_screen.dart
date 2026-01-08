import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/basic_details.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/rules.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/utils/app_theme_util.dart';

class RuleScreen extends StatelessWidget {
  const RuleScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final challenge = context.read<ChallengeViewModel>().getChallenges.first;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VSpace(height: 20),
          const Text('Basic Details').bold().fontSize(16).color(kWhiteColor50),
          const VSpace(height: 12),
          BasicDetails(challenge: challenge,),
          const VSpace(height: 20),
          const Text('Rules').bold().fontSize(16).color(kWhiteColor50),
          const VSpace(height: 12),
          const Rules(),
          const VSpace(height: 20),
          const Text('Awards').bold().fontSize(16).color(kWhiteColor50),
          const VSpace(height: 12),
          Container(
            padding: EdgeInsets.all(AppThemeUtil.radius(16)),
            decoration: BoxDecoration(
                color: kWhiteColor5,
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ZSvgIcon(
                  SvgAsset.cupOutline,
                  size: AppThemeUtil.radius(20),
                ),
                const VSpace(height: 12),
                const Text('Better health is the best reward, but you could also win a number of other exciting prizes from your favorite brands.\nFollow me on Instagram @just_geen to stay up to date as we announce the prizes!').regular().color(kWhiteColor70).fontSize(16),
                const VSpace(height: 4),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     const Text('•').regular().color(kWhiteColor70).fontSize(16),
                //     const HSpace(width: 8),
                //     const Text('Gym Shark Vouchers').regular().color(kWhiteColor70).fontSize(16).flexible(),
                //   ],
                // ),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     const Text('•').regular().color(kWhiteColor70).fontSize(16),
                //     const HSpace(width: 8),
                //     const Text('Electronics from some of your favorite tech brands').regular().color(kWhiteColor70).fontSize(16).flexible(),
                //   ],
                // ),
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     const Text('•').regular().color(kWhiteColor70).fontSize(16),
                //     const HSpace(width: 8),
                //     const Text('And a lot more exciting prizes').regular().color(kWhiteColor70).fontSize(16).flexible(),
                //   ],
                // ),
              ],
            ),
          ),
          const VSpace(height: 34),
        ],
      ),
    );
  }
}
