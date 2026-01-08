import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import 'fitness_journey_history_item.dart';

class WorkoutHistoryContent extends StatelessWidget {
  const WorkoutHistoryContent({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Workout History",
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VSpace(height: 20),
            const Text('12th September, 2024')
                .bold()
                .fontSize(16)
                .color(kWhiteColor50)
                .paddingSymmetric(horizontal: kWidthPadding),
            const VSpace(height: 12),
            ListView.builder(
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 4,
              itemBuilder: (context, index) {
                return const FitnessJourneyHistoryItem()
                    .paddingOnly(top: index == 0 ? 0 : kWidthPadding)
                    .onPressed(() {
                  AppNavigator.pushNamed(
                      context, AppRoute.fitnessJourneyHistoryScreen);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
