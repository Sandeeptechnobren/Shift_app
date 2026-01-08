
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/challenges/presentation/view_models/challenge_view_model.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/level_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/common.dart';

class LevelScreen extends StatelessWidget {
  const LevelScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BaseView<ChallengeViewModel>(
      builder: (context, challengeConsumer, child) {
        final levels = challengeConsumer.getChallenges.first.levels;
        return ListView.builder(
          padding: EdgeInsets.only(top: AppThemeUtil.height(20)),
          itemCount: levels.length,
          itemBuilder: (context, index){
            final level = levels[index];
            return LevelCard(
              selected: level.id == challengeConsumer.getSelectedLevel,
              title: level.title,
              description: level.description,
              steps: level.goal,
              imageUrl: level.imageUrl,
            ).onPressed(() {
              context.read<ChallengeViewModel>().setSelectedLevel = level.id;
            }).paddingOnly(bottom: 16);
          },
        ).paddingSymmetric(horizontal: kWidthPadding);
      }
    );
  }
}
