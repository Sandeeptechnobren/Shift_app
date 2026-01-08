import 'dart:async';

import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:flutter/material.dart';

class WorkoutSplashScreen extends StatefulWidget {
  const WorkoutSplashScreen({super.key});

  @override
  State<WorkoutSplashScreen> createState() => _WorkoutSplashScreenState();
}

class _WorkoutSplashScreenState extends State<WorkoutSplashScreen> {
  String displayText = "Ready to workout?";
  int countdown = 3;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 1), () {
      _startCountdown();
    });
  }

  void _startCountdown() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        setState(() {
          displayText = countdown.toString();
          countdown--;
        });
      } else {
        // Stop the timer when countdown finishes
        timer.cancel();
        AppNavigator.pushNamed(context, AppRoute.activeWorkoutScreen, extra: 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: displayText == 'Ready to workout?'
            ? Center(
                child: Text(displayText)
                    .extraBold()
                    .fontSize(36)
                    .color(kGreenColor),)
            : Center(
                child: Text(
                  displayText,
                )
                    .extraBold()
                    .fontSize(201.90)
                    .color(kGreenColor)
                    .letterSpacing(-2.22),
              ),
      ),
    );
  }
}
