import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/shared_widgets/common/app_list_tile.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'rule_screen.dart';

class ChallengeAboutTabView extends StatelessWidget {
  const ChallengeAboutTabView({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(
        horizontal: kWidthPadding,
      ),
      children: [
        const VSpace(height: 20),
        // SizedBox(
        //   width: double.infinity,
        //   height: AppThemeUtil.height(332),
        //   child: Stack(
        //     alignment: Alignment.center,
        //     children: [
        //       ClipRRect(
        //         borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
        //         child: Image.asset(
        //           ImageAsset.videoPlaceholder,
        //           fit: BoxFit.cover,
        //           width: double.infinity,
        //           height: AppThemeUtil.height(332),
        //         ),
        //       ),
        //
        //       Container(
        //         width: AppThemeUtil.radius(96),
        //         height: AppThemeUtil.radius(96),
        //         decoration: const ShapeDecoration(
        //           color: kBlackColor25,
        //           shape: OvalBorder(
        //             side: BorderSide(
        //               strokeAlign: BorderSide.strokeAlignOutside,
        //               color: kWhiteColor40,
        //             ),
        //           ),
        //         ),
        //         child: CircleAvatar(
        //           backgroundColor: Colors.transparent,
        //           child: Icon(
        //             Icons.play_arrow_rounded,
        //             size: AppThemeUtil.radius(58),
        //             color: kWhiteColor,
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        const RuleScreen(),
        const VSpace(height: 20),

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppThemeUtil.radius(12)),
          decoration: BoxDecoration(color: kWhiteColor5, borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))),
          child: AppListTile(
            leading: CircleAvatar(
              maxRadius: AppThemeUtil.radius(20),
              backgroundColor: kWhiteColor5,
              child: ZSvgIcon(
                SvgAsset.logout,
                size: AppThemeUtil.radius(20),
                color: kError500,
              ),
            ),
            title: const Text('Exit challenge').regular().fontSize(14).color(kError500),
            trailing: ZSvgIcon(
              SvgAsset.altArrowRight,
              size: AppThemeUtil.radius(20),
              color: kError500,
            ),
          ),
        ).onPressed(() async {
          final challengeProvider = context.read<ChallengeViewModel>();
          await challengeProvider.exitChallenge(
            context,
            requestBody: {
              "userChallengeId": challengeProvider.getUserChallenge.userChallengeId
            }
          );
        }),
        const VSpace(height: 64.0),
      ],
    );
  }
}
