import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../view_models/challenge_view_model.dart';
import 'challenge_goal_card.dart';
import 'end_challenge_confetti_modal_content.dart';
import 'user_challenge_item.dart';

class ChallengeLeaderboardUpperContent extends StatelessWidget {
  const ChallengeLeaderboardUpperContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ChallengeViewModel>(
        builder: (context, consumer, child) {
          int totalDuration = consumer.getUserChallenge.totalChallengeDays;
          int daysLeft = consumer.getUserChallenge.daysLeft;

          int daysDone = totalDuration - daysLeft;

          String challengeDurationText = "$daysDone/$totalDuration";

          return Column(
            children: [
              const VSpace(height: 16),
              const ChallengeGoalCard(),
              const VSpace(height: 20),
              HelperUtil.isChallengeClosed(consumer.getChallenges.isNotEmpty? consumer.getChallenges.first.endDate : '')
                  ? Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppThemeUtil.width(16),
                  vertical: AppThemeUtil.height(12),
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                    color: kWhiteColor.withOpacity(0.08),
                    border: Border.all(color: kWhiteColor10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: kWhiteColor5,
                          borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                      ),
                      padding: EdgeInsets.only(
                          left: AppThemeUtil.radius(4),
                          right: AppThemeUtil.radius(12),
                          top: AppThemeUtil.radius(4),
                          bottom: AppThemeUtil.radius(4)
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            maxRadius: AppThemeUtil.radius(25),
                            backgroundImage: AssetImage(ImageAsset.gina),
                          ),
                          const HSpace(width: 10),
                          ClipRRect(
                            child: Row(
                              children: [
                                const Text('See Notice').medium().fontSize(14).color(kGreenColor),
                                const HSpace(width: 4),
                                ZSvgIcon(
                                  SvgAsset.altArrowRight,
                                  size: AppThemeUtil.radius(24),
                                  color: kGreenColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).onPressed(() {
                      AppDialog.popUpModal(
                          context,
                          modalContent: const EndChallengeConfettiModalContent(),
                      );
                    }),
                    SizedBox(
                      height: AppThemeUtil.height(24),
                      child: const VerticalDivider(color: Color(0xFF5F6B76)),
                    ),
                    const Text('Challenge\nHas Ended').extraBold().fontSize(24).height(26, 24).color(kError300),
                  ],
                ),
              )
                  : Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppThemeUtil.width(16),
                  vertical: AppThemeUtil.height(12),
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                    color: kWhiteColor.withOpacity(0.08),
                    border: Border.all(color: kWhiteColor10)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    UserChallengeItem(
                      icon: SvgAsset.calendar2,
                      value: challengeDurationText,
                      //consumer.getUserChallenge.daysLeft.toString(),
                      status: 'Duration',
                    ),
                    SizedBox(
                      height: AppThemeUtil.height(24),
                      child: const VerticalDivider(color: Color(0xFF5F6B76)),
                    ),
                    UserChallengeItem(
                      icon: SvgAsset.flag2,
                      value: consumer.getUserChallenge.dailyCap.toString().toCurrencyFormat,
                      status: 'TARGET',
                    ),
                    SizedBox(
                      height: AppThemeUtil.height(24),
                      child: const VerticalDivider(color: Color(0xFF5F6B76)),
                    ),
                    UserChallengeItem(
                      icon: SvgAsset.running,
                      value: consumer.getUserChallenge.level.capitalize(),
                      status: 'LEVEL',
                    ),
                  ],
                ),
              ),
              const VSpace(height: 24),
            ],
          );
        }
    );
  }
}
