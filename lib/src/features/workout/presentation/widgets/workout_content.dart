import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/workout/presentation/widgets/fitness_journey_item.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import 'plan_item.dart';
import 'quick_workout_item.dart';
import 'workout_tracker.dart';

class WorkoutContent extends StatelessWidget {
  const WorkoutContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const VSpace(height: 20),
          const WorkoutTracker().paddingSymmetric(horizontal: kWidthPadding),
          const VSpace(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Fitness Journey').bold().fontSize(16).color(kWhiteColor50),
              AppTextButton(
                onPressed: (){
                  AppNavigator.pushNamed(context, AppRoute.rateWorkout);
                },
                text: 'See all',
              ),
            ],
          ).paddingSymmetric(horizontal: kWidthPadding),
          const VSpace(height: 12),
          SizedBox(
            height: AppThemeUtil.height(250),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index){
                return const FitnessJourneyItem()
                    .paddingOnly(left: index == 0 ? kWidthPadding : 0, right: index == 2 ? kWidthPadding : 20).
                onPressed((){
                  AppNavigator.pushNamed(context, AppRoute.fitnessJourneyScreen);
                });
              },
            ),
          ),
          const VSpace(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Gina’s top workouts').bold().fontSize(16).color(kWhiteColor50),
              AppTextButton(
                onPressed: (){},
                text: 'See all',
              ),
            ],
          ).paddingSymmetric(horizontal: kWidthPadding),
          const VSpace(height: 12),
          SizedBox(
            height: AppThemeUtil.height(307),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index){
                return const PlanItem().paddingOnly(left: index == 0 ? kWidthPadding : 0, right: index == 2 ? kWidthPadding : 16);
              },
            ),
          ),
          const VSpace(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Quick Workouts').bold().fontSize(16).color(kWhiteColor50),
              AppTextButton(
                onPressed: (){},
                text: 'See all',
              ),
            ],
          ).paddingSymmetric(horizontal: kWidthPadding),
          const VSpace(height: 12),
          ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: 3,
            itemBuilder: (context, index){
              return const QuickWorkoutItem().paddingOnly(bottom: 16);
            },
          ).paddingSymmetric(horizontal: kWidthPadding),
        ],
      ),
    );
  }
}
