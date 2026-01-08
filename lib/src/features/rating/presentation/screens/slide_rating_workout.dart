import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import 'package:flutter_xlider/flutter_xlider.dart';

import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../shared_widgets/common/v_space.dart';

class RatingWorkoutScreen extends StatefulWidget {
  const RatingWorkoutScreen({super.key});

  @override
  State<RatingWorkoutScreen> createState() => _RatingWorkoutScreenState();
}

class _RatingWorkoutScreenState extends State<RatingWorkoutScreen> {
  double _currentValue = 0;

  final Map<int, Map<String, String>> levels = {
    10: {"title": "WILD", "desc": "Mission Impossible"},
    8: {"title": "VERY HARD", "desc": "My whole body is tired"},
    6: {"title": "CHALLENGING", "desc": "Breathing hard"},
    4: {"title": "MODERATE", "desc": "Like a slow jog"},
    2: {"title": "VERY LIGHT", "desc": "Like a brisk walk"},
    0: {"title": "JUST RIGHT", "desc": "Comfortable"},
  };

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Rate workout",
      appBarActions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        )
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "SELECT DIFFICULTY",
              style: TextStyle(color: kWhiteColor, letterSpacing: 1),
            ).extraBold().fontSize(20),
            const VSpace(height: 4),
            const Text(
              "Slide to tell us how you feel about today’s workout",
              style: TextStyle(color: kWhiteColor40),
            ).regular().fontSize(14),
            const VSpace(height: 20),

            // === BODY ===
            Expanded(
                child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // LEFT LABELS
                Expanded(
                  child: ListView(
                    children: levels.keys.map((key) {
                      final isActive = _currentValue.round() == key;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              key.toString(),
                            ).extraBold().fontSize(32).color(
                                  isActive
                                      ? (key <= 6 ? kYellowColor : kSliderKey)
                                      : kWhiteColor30,
                                ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    levels[key]!["title"]!,
                                  ).fontSize(24).extraBold().color(
                                      isActive ? Colors.white : Colors.white54),
                                  Text(
                                    levels[key]!["desc"]!,
                                    style: const TextStyle(
                                      color: Colors.white38,
                                    ),
                                  ).regular().fontSize(14),
                                ],
                              ),
                            ),
                            Visibility(
                              visible: true,
                              child: Container(
                                width: 50,
                                height: 2, // adjust to touch slider
                                color: kPrimary100,
                                  margin: const EdgeInsets.only(right: 0)
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // RIGHT SLIDER
                SizedBox(
                  width: 40,
                  child: Column(
                    children: [
                      Expanded(
                        child: FlutterSlider(
                          axis: Axis.vertical,
                          rtl: true,
                          // vertical direction
                          values: [_currentValue],
                          max: 10,
                          min: 0,
                          step: const FlutterSliderStep(step: 2),
                          onDragging: (handlerIndex, lowerValue, upperValue) {
                            setState(() => _currentValue = lowerValue);
                          },
                          handlerHeight: 60,
                          handlerWidth: 50,
                          handlerAnimation:
                              FlutterSliderHandlerAnimation(scale: 1.0),
                          handler: FlutterSliderHandler(
                            decoration: BoxDecoration(),
                            child: Container(
                              decoration: BoxDecoration(
                                color: kGreenColor,
                                borderRadius: BorderRadius.circular(AppThemeUtil.radius(28)),
                              ),
                              child: Center(
                                child: Image.asset(
                                  ImageAsset.sliderUpArrow,
                                  // your double-arrow asset
                                  height: AppThemeUtil.radius(20),
                                  width: AppThemeUtil.radius(20),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          trackBar: FlutterSliderTrackBar(
                            activeTrackBarHeight: 40,
                            inactiveTrackBarHeight: 40,
                            activeTrackBar: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  kSliderOrange, // red
                                  kYellowColor, // yellow
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                            ),
                            inactiveTrackBar: BoxDecoration(
                              color: kDisabledColor,
                              borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                              border: Border.all(
                                color: kGreenColor40,  // 👈 your border color
                                width: 1,
                              ),
                            ),
                          ),
                          tooltip: FlutterSliderTooltip(
                            disabled: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                HSpace(width: 20)
              ],
            )),

            const SizedBox(height: 20),
            AppPrimaryButton(
              onPressed: () {
                final selectedKey = _currentValue.round();
                final selectedItem = levels[selectedKey];
                AppNavigator.pushNamed(context, AppRoute.rateOptionWorkout,
                    extra: selectedItem?["title"]);
              },
              color: Colors.transparent,
              textColor: kGreenColor,
              text: "Submit",
              minWidth: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
