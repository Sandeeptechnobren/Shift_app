import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../workout/presentation/widgets/set_weight_modal.dart';
import '../widgets/profile_tab.dart';
import '../widgets/set_breather_time_modal.dart';
import '../widgets/set_height_modal.dart';
import '../widgets/workout_setting_bg.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';

class WorkoutSettingScreen extends StatefulWidget {
  const WorkoutSettingScreen({super.key});

  @override
  State<WorkoutSettingScreen> createState() => _WorkoutSettingScreenState();
}

class _WorkoutSettingScreenState extends State<WorkoutSettingScreen> {
  dynamic selectedWeight;
  dynamic selectedBreatherTime;
  dynamic selectedHeight;

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Workout Settings",
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
          child: Column(
            children: [
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Workout History',
                  svgName: SvgAsset.calendar,
                  onTap: () {
                    AppNavigator.pushNamed(context, AppRoute.workoutHistory);
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Equipment weight',
                  svgName: SvgAsset.equipmentWeight,
                  onTap: () {
                    AppNavigator.pushNamed(context, AppRoute.equipmentWeight);
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Breather time',
                  svgName:  SvgAsset.breatherTime,
                  trailingText: selectedBreatherTime,
                  onTap: () async {
                    selectedBreatherTime = await AppDialog.popUpModal(
                      context,
                      modalContent: SetBreatherTimeModalContent(selectedBreatherTime: selectedBreatherTime ?? "",),
                    );
                    if (selectedBreatherTime != null) {
                      setState(() {
                      });
                      AppDialog.showSuccessAlert(context, 'Breath time updated');
                    }
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Weight',
                  svgName: SvgAsset.weight,
                  trailingText: selectedWeight,
                  onTap: () async {
                    selectedWeight = await AppDialog.popUpModal(
                      context,
                      modalContent: SetWeightModalContent(isEquipmentWeight: false,selectedWeight: selectedWeight ?? "",),
                    );
                    if (selectedWeight != null) {
                      setState(() {
                      });
                      AppDialog.showSuccessAlert(context, 'Weight updated');
                    }
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Height',
                  svgName: SvgAsset.height,
                  trailingText: selectedHeight,
                  onTap: () async {
                    selectedHeight = await AppDialog.popUpModal(
                      context,
                      modalContent: SetHeightModalContent(selectedHeight: selectedHeight ?? ""),
                    );
                    if (selectedHeight != null) {
                      setState(() {
                      });
                      AppDialog.showSuccessAlert(context, 'Height updated');
                    }
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Adjust journey',
                  svgName: SvgAsset.dumbellOutline,
                  onTap: () {
                    AppNavigator.pushNamed(context, AppRoute.adjustJourney);
                  },
                ),
              ),
              VSpace(height: 15),
              WorkoutSettingBackground(
                child: ProfileTab(
                  text: 'Restart progress',
                  svgName: SvgAsset.restartProgress,
                  onTap: () {},
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
