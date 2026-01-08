import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/participant_detail_modal_content.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/routing/app_dialog.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../view_models/challenge_view_model.dart';
import '../widgets/leaderboard_item.dart';

class ChallengeLeaderBoardTabView extends StatefulWidget {
  const ChallengeLeaderBoardTabView({
    super.key,
  });

  @override
  State<ChallengeLeaderBoardTabView> createState() => _ChallengeLeaderBoardTabViewState();
}

class _ChallengeLeaderBoardTabViewState extends State<ChallengeLeaderBoardTabView> {

  @override
  void initState() {
    context.read<ChallengeViewModel>().broadcastUserToParticipants();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BaseView<ChallengeViewModel>(
          builder: (context, consumer, child) {
            if (consumer.getComponentLoading('leaderboard') && consumer.getLeaderBoardParticipants.isEmpty) {
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.25,
                child: const Center(child: ZLoading()),
              );
            }
            return AppLoadMore(
              isFinish: consumer.isLeaderboardParticipantsFinish,
              onLoadMore: () => _fetchGroupMembers(consumer.getLeaderboardMeta.currentPage + 1),
              children: [
                const VSpace(height: 32.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Participants').medium().fontSize(16).color(kWhiteColor40),
                    Container(
                      padding: EdgeInsets.only(
                        left: AppThemeUtil.width(12),
                        right: AppThemeUtil.width(8),
                        top: AppThemeUtil.height(8),
                        bottom: AppThemeUtil.height(8),
                      ),
                      decoration: BoxDecoration(
                        color: kWhiteColor5,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(32)),
                      ),
                      child: Row(
                        children: [
                          ZSvgIcon(
                            SvgAsset.chart,
                            size: AppThemeUtil.radius(20),
                            color: kWhiteColor,
                          ),
                          const HSpace(width: 10),
                          const Text('Activities').medium().fontSize(16).color(kWhiteColor),
                          const HSpace(width: 5),
                          ZSvgIcon(
                            SvgAsset.altArrowRight,
                            size: AppThemeUtil.radius(20),
                            color: kWhiteColor,
                          ),
                        ],
                      ),
                    ).onPressed(() {
                      AppNavigator.pushNamed(context, AppRoute.challengeActivitiesScreen);
                    }),
                  ],
                ),
                const VSpace(height: 16.0),
                ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  itemCount: consumer.getLeaderBoardParticipants.length,
                  itemBuilder: (context, index) {
                    final participant = consumer.getLeaderBoardParticipants[index];
                    return LeaderBoardItem(
                      position: index + 1,
                      participant: participant,
                    ).onPressed(() {
                      // print(participant.id);
                      // return;
                      AppDialog.popUpModal(
                        context,
                        modalContent: ParticipantDetailModalContent(participant: participant),
                      );
                    }).paddingOnly(bottom: 8);
                  },
                ),
                const VSpace(height: 64.0),
              ],
            );
          },
        ).expanded(),
      ],
    ).paddingSymmetric(horizontal: kWidthPadding);
  }

  Future<void> _fetchGroupMembers([int pageNumber=1]) async {
    final challengeProvider = context.read<ChallengeViewModel>();
    await challengeProvider.fetchLeaderboard(
      pageNumber: pageNumber,
      challengeId: challengeProvider.getChallenges.isNotEmpty ? challengeProvider.getChallenges.first.id : '',
    );
  }
}
