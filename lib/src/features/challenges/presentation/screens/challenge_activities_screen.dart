import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/challenge_activity_item.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../view_models/challenge_view_model.dart';

class ChallengeActivitiesScreen extends StatefulWidget {
  const ChallengeActivitiesScreen({super.key});

  @override
  State<ChallengeActivitiesScreen> createState() => _ChallengeActivitiesScreenState();
}

class _ChallengeActivitiesScreenState extends State<ChallengeActivitiesScreen> {

  Future<void> fetchActivities([int pageNumber = 1]) async{
    if(!mounted) return;
    final challengeProvider = context.read<ChallengeViewModel>();
    await challengeProvider.fetchSessionActivities(
      challengeProvider.getUserChallenge.userChallengeId,
      pageNumber: pageNumber,
    );
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      await fetchActivities();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Activities',
      child: BaseView<ChallengeViewModel>(
        builder: (context, challengeConsumer, child) {
          if (challengeConsumer.getComponentLoading('sessionActivities') && challengeConsumer.getSessionActivities.isEmpty) {
            return const Center(child: ZLoading());
          }

          if(challengeConsumer.isComponentErrorType('sessionActivities')){
            return Center(child: Text(challengeConsumer.componentErrorType?['error']?? '').bold().fontSize(16).color(kWhiteColor));
          }

          if(challengeConsumer.getSessionActivities.isEmpty){
            return Center(child: const Text('No session activity found.').bold().fontSize(16).color(kWhiteColor));
          }

          return AppLoadMore(
            isFinish: challengeConsumer.isSessionActivitiesFinish,
            onLoadMore: () => fetchActivities(challengeConsumer.getSessionActivitiesMeta.currentPage + 1),
            children: [
              const VSpace(height: 20.0),
              ListView.builder(
                primary: false,
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(
                    vertical: AppThemeUtil.height(24)
                ),
                itemCount: challengeConsumer.getSessionActivities.length,
                itemBuilder: (context, index){
                  int currentIndex = challengeConsumer.getSessionActivities.length - index;
                  final activity = challengeConsumer.getSessionActivities[index];
                  return ChallengeActivityItem(
                    session: activity,
                    index: currentIndex,
                  ).paddingOnly(bottom: 24);
                },
              )
            ],
          );
        }
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }
}
