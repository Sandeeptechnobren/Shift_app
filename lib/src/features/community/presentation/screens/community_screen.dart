import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_gradient_button.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/utils/url_launcher_util.dart';
import '../../../../shared_widgets/base/nav_header.dart';
import '../../../challenges/presentation/view_models/challenge_view_model.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      child: Column(
        children: [
          const NavHeader(
            title: 'Community',
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const VSpace(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                      child: Image.asset(
                        ImageAsset.community,
                        fit: BoxFit.cover,
                        height: AppThemeUtil.height(400),
                        width: double.infinity,
                      ),
                    ),
                    // Container(
                    //   width: AppThemeUtil.radius(96),
                    //   height: AppThemeUtil.radius(96),
                    //   decoration: const ShapeDecoration(
                    //     color: kBlackColor25,
                    //     shape: OvalBorder(
                    //       side: BorderSide(
                    //         strokeAlign: BorderSide.strokeAlignOutside,
                    //         color: kWhiteColor40,
                    //       ),
                    //     ),
                    //   ),
                    //   child: CircleAvatar(
                    //     backgroundColor: Colors.transparent,
                    //     child: ZSvgIcon(
                    //       SvgAsset.lockKeyHole,
                    //       size: AppThemeUtil.radius(32),
                    //       color: kWhiteColor,
                    //     ),
                    //   ),
                    // ),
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
                          const Text("Coming soon on Premium").extraBold().fontSize(24).color(kWhiteColor),
                        ],
                      ),
                    ).position(bottom: 18),
                  ],
                ),
                const VSpace(height: 16),
                const Text('The Geen community').extraBold().fontSize(32).color(kWhiteColor).alignText(TextAlign.center),
                const VSpace(height: 5),
                const Text('Connect with a community of like-minded individuals ready to support you on your fitness journey, whether its sharing a walk, joining challenges, or cheering each other on.').regular().fontSize(16).color(kWhiteColor60).alignText(TextAlign.center),
                const VSpace(height: 16),
                AppGradientButton(
                  text: "Join Community",
                  minWidth: double.infinity,
                  onPressed: () async{
                    await UrlLauncherUtil().openUrl("https://chat.whatsapp.com/BRJNxPLjQzrAfKGFwNKFqx");
                  },
                )
              ],
            ),
          ).paddingSymmetric(horizontal: kWidthPadding).expanded(),
        ],
      ),
    );
  }
}
