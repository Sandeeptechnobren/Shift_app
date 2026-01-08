import 'dart:async';

import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../widgets/set_weight_modal.dart';

class ActiveWorkoutDayScreen extends StatefulWidget {
  const ActiveWorkoutDayScreen({super.key, required this.day});

  final int day;

  @override
  State<ActiveWorkoutDayScreen> createState() => _ActiveWorkoutDayScreenState();
}

class _ActiveWorkoutDayScreenState extends State<ActiveWorkoutDayScreen> {
  String? selectedWeight;

  Timer? _timer;
  int _elapsed = 0;
  bool _isRunning = false;
  bool _isPaused = false;
  int totalSeconds = 30;

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Day ${widget.day}",
      onNavigateBack: () {
        if (widget.day == 1) {
          AppNavigator.pop(context);
        }
        AppNavigator.pop(context);
      },
      bottomNavigationBar: AppBottomNavWrapper(
        child: Row(
          children: [
            AppPrimaryButton(
              onPressed: () {},
              color: kWhiteColor.withOpacity(0.05000000074505806),
              textColor: kGreenColor,
              text: "Back",
            ).expanded(),
            const HSpace(width: 16),
            AppPrimaryButton(
              onPressed: () {
                AppNavigator.pushNamed(context, AppRoute.workoutBreakScreen);
              },
              text: "Mark as done",
            ).expanded(),
          ],
        ),
      ),
      child: widget.day == 4
          ? _buildWidget3()
          : widget.day == 3
              ? _buildWidget2()
              : _buildWidget1(),
    );
  }

  Widget _buildWidget2() {
    return ListView(children: [
      Container(
        width: double.infinity,
        height: AppThemeUtil.height(499),
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(),
        child: Image.asset(
          ImageAsset.exercise2,
          fit: BoxFit.cover,
        ),
      ),
      const VSpace(height: 20),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: kWidthPadding),
        child: IntrinsicHeight(
          // ensures both children align in height
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// Play Button (auto height = card height)
              InkWell(
                onTap: () {
                  print("Check ===> run $_isRunning");
                  print("Check ===> pause $_isPaused");
                  if (!_isRunning) {
                    _startTimer();
                  } else if (_isPaused) {
                    _resumeTimer();
                  } else {
                    _pauseTimer();
                  }
                },
                child: Container(
                  width: 90,
                  decoration: BoxDecoration(
                    color: kError400,
                    borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(12)),
                  ),
                  child: Icon(
                    !_isRunning
                        ? Icons.play_arrow
                        : _isPaused
                            ? Icons.play_arrow
                            : Icons.pause,
                    color: kBlackColor,
                    size: 60,
                  ),
                ),
              ),

              const HSpace(width: 12),

              /// Right Exercise Card (controls total height)
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(AppThemeUtil.radius(16)),
                  decoration: ShapeDecoration(
                    color: kWhiteColor.withOpacity(0.05),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppThemeUtil.radius(16)),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Cobra stretch")
                          .extraBold()
                          .fontSize(32)
                          .color(kWhiteColor),
                      const VSpace(height: 6),
                      Text(
                        _isRunning ? _formatTime(_elapsed) : "00:$totalSeconds",
                      ).extraBold().fontSize(32).color(kYellowColor),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ]);
  }

  Widget _buildWidget3() {
    return ListView(children: [
      Container(
        width: double.infinity,
        height: AppThemeUtil.height(499),
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(),
        child: Image.asset(
          ImageAsset.exercise3,
          fit: BoxFit.cover,
        ),
      ),
      const VSpace(height: 20),
      Container(
        padding: EdgeInsets.all(AppThemeUtil.radius(16)),
        decoration: ShapeDecoration(
          color: kWhiteColor.withOpacity(0.05000000074505806),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
          ),
        ),
        child: Column(
          children: [
            const Text(
              'dumbell punches',
            ).extraBold().fontSize(32).color(kWhiteColor),
            const VSpace(height: 16),
            const Text(
              'X 8',
            ).extraBold().fontSize(32).color(kYellowColor),
          ],
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
      const VSpace(height: 20),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: ShapeDecoration(
          color: kWhiteColor.withOpacity(0.07999999821186066),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ZSvgIcon(
                  SvgAsset.dumbellOutline,
                  size: AppThemeUtil.radius(32.0),
                  color: kWhiteColor,
                ),
                const HSpace(width: 16),
                Text(
                  selectedWeight ?? 'Select equipment weight',
                )
                    .fontSize(16)
                    .color(kWhiteColor.withOpacity(0.6000000238418579))
                    .letterSpacing(-0.18),
              ],
            ),
            ZSvgIcon(
              SvgAsset.altArrowRight,
              size: AppThemeUtil.radius(32.0),
              color: kWhiteColor,
            ),
          ],
        ),
      ).onPressed(() async {
        selectedWeight = await AppDialog.popUpModal(
          context,
          modalContent: SetWeightModalContent(
              isEquipmentWeight: true, selectedWeight: selectedWeight ?? ""),
        );
        if (selectedWeight != null) {
          setState(() {});
        }
      }).paddingSymmetric(horizontal: kWidthPadding)
    ]);
  }

  Widget _buildWidget1() {
    return ListView(children: [
      Container(
        width: double.infinity,
        height: AppThemeUtil.height(499),
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(),
        child: Image.asset(
          ImageAsset.exercise1,
          fit: BoxFit.cover,
        ),
      ),
      const VSpace(height: 20),
      Container(
        padding: EdgeInsets.all(AppThemeUtil.radius(16)),
        decoration: ShapeDecoration(
          color: kWhiteColor.withOpacity(0.05000000074505806),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
          ),
        ),
        child: Column(
          children: [
            const Text(
              'jumping jacks',
            ).extraBold().fontSize(32).color(kWhiteColor),
            const VSpace(height: 16),
            const Text(
              'X 12',
            ).extraBold().fontSize(32).color(kYellowColor),
          ],
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
    ]);
  }

  void _startTimer() {
    if (_isRunning && !_isPaused) return; // already running

    setState(() {
      if (!_isRunning) {
        _elapsed = 0; // reset when starting fresh
      }
      _isRunning = true;
      _isPaused = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_elapsed < totalSeconds) {
        setState(() {
          _elapsed++;
        });
      } else {
        timer.cancel();
        setState(() {
          _isRunning = false;
        });
      }
    });
  }

  void _pauseTimer() {
    if (!_isRunning || _isPaused) return;
    _timer?.cancel();
    setState(() {
      _isPaused = true;
    });
  }

  void _resumeTimer() {
    if (!_isRunning || !_isPaused) return;
    setState(() {
      _isPaused = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_elapsed < totalSeconds) {
        setState(() {
          _elapsed++;
        });
      } else {
        timer.cancel();
        setState(() {
          _isRunning = false;
        });
      }
    });
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
