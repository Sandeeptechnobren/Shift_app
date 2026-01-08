import 'dart:async';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/center_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import '../../../../shared_widgets/common/app_circular_progress.dart';

class WorkoutBreakScreen extends StatefulWidget {
  const WorkoutBreakScreen({super.key});

  @override
  State<WorkoutBreakScreen> createState() => _WorkoutBreakScreenState();
}

class _WorkoutBreakScreenState extends State<WorkoutBreakScreen> {
  final totalCountdown = ValueNotifier<int>(30);
  // final countdown = totalCountdown.value;
  final percentageNotifier = ValueNotifier<double>(1.0); // Start at 100% (fully colored)

  @override
  void initState() {
    super.initState();
    // Start the countdown with a slight delay
    Timer(const Duration(seconds: 1), () {
      _startCountdown();
    });
  }

  void _startCountdown() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (totalCountdown.value > 0) {
        totalCountdown.value --;
        percentageNotifier.value = totalCountdown.value.toDouble();
      } else {
        // Stop the timer when countdown finishes
        timer.cancel();
        // Navigate or pop when countdown ends
        AppNavigator.pop(context);
      }
    });
  }

  @override
  void dispose() {
    percentageNotifier.dispose(); // Dispose the notifier when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                ValueListenableBuilder<double>(
                  valueListenable: percentageNotifier,
                  builder: (context, value, child) {
                    return AppCircularProgress(
                      valueNotifier: percentageNotifier, // Pass the percentage notifier
                    );
                  },
                ),
                ValueListenableBuilder<int>(
                  valueListenable: totalCountdown,
                  builder: (context, value, child) {
                    return Text("${totalCountdown.value}")
                        .extraBold()
                        .fontSize(36)
                        .color(kGreenColor);
                  },
                ),
              ],
            ).toCenter(),
            VSpace(height: 24),
            Text('Take a breather'.toUpperCase())
                .extraBold()
                .fontSize(24)
                .color(
              kWhiteColor.withOpacity(0.5),
            ),
          ],
        ),
      ),
    );
  }
}
