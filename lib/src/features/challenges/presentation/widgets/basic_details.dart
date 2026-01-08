import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/challenges/presentation/widgets/content_item.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../domain/challenge/challenge_model.dart';

class BasicDetails extends StatelessWidget {
  const BasicDetails({
    super.key,
    required this.challenge,
  });

  final ChallengeModel challenge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(16)),
      decoration: BoxDecoration(
          color: kWhiteColor5,
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(16))
      ),
      child: Column(
        children: [
          ContentItem(
            regularText: 'This challenge is available for participants within the age of ',
            boldText: '18 - 60',
            assetName: SvgAsset.hiking,
          ),
          const VSpace(height: 32),
          ContentItem(
            regularText: 'Walk With Just Geen is happening from the ',
            boldText: '${DateTime.parse(challenge.startDate).format('dd MMMM, yyyy')} - ${DateTime.parse(challenge.endDate).format('dd MMMM, yyyy')}',
            assetName: SvgAsset.calendar,
          ),
          // const VSpace(height: 32),
          // ContentItem(
          //   regularText: 'The goal is to reach up to 1,000,000 steps, depending on your group. The daily goal is set to a ',
          //   boldText: 'max of 23,000 steps',
          //   assetName: SvgAsset.ranking,
          // ),
          const VSpace(height: 32),
          ContentItem(
            regularText: 'Participants who start late have the chance to catch up with others.',
            assetName: SvgAsset.handShake,
          ),
          const VSpace(height: 32),
          ContentItem(
            regularText: 'The winner is determined by the time taken to complete their overall steps.',
            assetName: SvgAsset.stopWatch,
          ),
        ],
      ),
    );
  }
}
