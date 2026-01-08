
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/challenges/presentation/screens/challenge_about_tab_view.dart';
import 'package:fitness/src/features/challenges/presentation/screens/challenge_leaderboard_tab_view.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/challenge_about_upper_content.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/challenge_leaderboard_upper_content.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/challenge_starter_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../step/presentation/widgets/group_tab_switcher.dart';
import '../view_models/challenge_view_model.dart';
import '../widgets/challenge_achievement_upper_content.dart';
import 'challenge_achievement_tab_view.dart';

class ChallengeChartScreen extends StatefulWidget {
  const ChallengeChartScreen({
    super.key,
  });

  @override
  State<ChallengeChartScreen> createState() => _ChallengeChartScreenState();
}

class _ChallengeChartScreenState extends State<ChallengeChartScreen> with TickerProviderStateMixin {
  late TabController _controller;
  final _currentIndex = ValueNotifier<int>(0);

  @override
  void initState() {
    _controller = TabController(length: 3, vsync: this);
    _controller.addListener(_handleTabChange);
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      final challengeProvider = context.read<ChallengeViewModel>();
      challengeProvider.emitUserChallenge();
      challengeProvider.broadcastUserChallenge();
      if(challengeProvider.getChallenges.isNotEmpty){
        await challengeProvider.fetchLeaderboard(challengeId: challengeProvider.getChallenges.first.id);
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, _) {
          return [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppThemeUtil.width(kWidthPadding)),
                    child: ValueListenableBuilder<int>(
                      valueListenable: _currentIndex,
                      builder: (context, currentIndexValue, child) {
                        if(currentIndexValue == 1){
                          return const ChallengeAchievementUpperContent();
                        }
                        if(currentIndexValue == 2){
                          return const ChallengeAboutUpperContent();
                        }
                        return const ChallengeLeaderboardUpperContent();
                      }
                    ),
                  ),
                ],
              ),
            ),
          ];
        },
        body: Column(
          children: <Widget>[
            GroupTabSwitcher(
              controller: _controller,
              labelPadding: EdgeInsets.zero,
              tabs:[
                const Text("Leaderboard").fontSize(14).textScale(TextScaler.noScaling),
                const Text("Achievements").fontSize(14).textScale(TextScaler.noScaling),
                const Text("About").fontSize(14).textScale(TextScaler.noScaling),
              ],
            ),
            ColoredBox(
              color: kPrimaryColor,
              child: TabBarView(
                controller: _controller,
                children: const [
                  ChallengeLeaderBoardTabView(),
                  ChallengeAchievementTabView(),
                  ChallengeAboutTabView(),
                ],
              ),
            ).expanded(),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: BaseView<ChallengeViewModel>(
        builder: (context, challengeConsumer, child) {
          return ChallengeStarterButton(
            dailyStep: challengeConsumer.getUserChallenge.totalSteps,
          );
        }
      ),
    );
  }

  void _handleTabChange() {
    if (_controller.indexIsChanging) {
      _currentIndex.value = _controller.index;
    }else{
      _currentIndex.value = _controller.index;
    }
  }
}
