import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../shared_widgets/buttons/app_icon_text_button.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class DayWorkOutHistoryScreen extends StatefulWidget {
  const DayWorkOutHistoryScreen({super.key, required this.day});
  final int day;

  @override
  State<DayWorkOutHistoryScreen> createState() => _DayWorkOutHistoryScreenState();
}

class _DayWorkOutHistoryScreenState extends State<DayWorkOutHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Day ${widget.day}",
      bottomNavigationBar: AppBottomNavWrapper(
        backgroundColor: kWhiteColor10,
        child: AppIconTextButton(
          onPressed: () {
          },
          color: kGreenColor30,
          borderColor: kGreenColor30,
          text: 'Completed',
          fontSize: 14,
          icon: CircleAvatar(radius: 10,backgroundColor: kGreenDeepColor,child: Icon(Icons.check, size: AppThemeUtil.radius(18),)),
          textColor: kGreenDeepColor,
        ),
      ),
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: kWidthPadding),
        children: [
          VSpace(height: 20),
          Container(
            padding: EdgeInsets.all(AppThemeUtil.radius(16)),
            decoration: ShapeDecoration(
              color: Color(0x19FDC449),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VSpace(height: 16),
                Text(
                  'Day ${widget.day}',
                ).extraBold().fontSize(32).color(kWhiteColor).height(02, 32),
                const VSpace(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: ShapeDecoration(
                        color: Color(0x19FAD157),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        '6 exercises',
                      ).bold().fontSize(16).color(kYellowColor).height(06, 16),
                    ),
                    const HSpace(width: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            ZSvgIcon(
                              SvgAsset.clock,
                              size: AppThemeUtil.radius(16),
                              color: kWhiteColor,
                            ),
                            const HSpace(width: 4),
                            const Text(
                              '20 Mins',
                            ).extraBold().fontSize(12).letterSpacing(-0.13).color(kWhiteColor),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const VSpace(height: 20),

          /// 🔹 Exercise cards list
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Jumping Jacks",
            reps: "X8",
            timer: "00:30",
          ),
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Incline Push-Ups",
            reps: "X8",
          ),
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Plie Squats",
            reps: "X6",
          ),
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Backward Lunges",
            reps: "X10",
          ),
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Heel Touch",
            reps: "X1",

          ),
          ExerciseCard(
            image: ImageAsset.fitnessImage2,
            title: "Cobra Stretch",
            reps: "X12",
            timer: "00:30",
          ),
        ],
      ),
    );
  }
}



class ExerciseCard extends StatelessWidget {
  final String image;
  final String title;
  final String reps;
  final String? timer;

  const ExerciseCard({
    Key? key,
    required this.image,
    required this.title,
    required this.reps,
    this.timer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhiteColor10, // dark background like screenshot
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          /// Left - Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          /// Middle - Title + Reps
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                ).fontSize(20).extraBold().color(kWhiteColor),
                const SizedBox(height: 4),
                Text(
                  reps,
                ).fontSize(20).extraBold().color(kYellowColor),
              ],
            ),
          ),

          /// Right - Timer (optional)
          if (timer != null)
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                timer!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

