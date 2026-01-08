import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/v_space.dart';

class AdjustJourneyScreen extends StatefulWidget {
  const AdjustJourneyScreen({super.key});

  @override
  State<AdjustJourneyScreen> createState() => _AdjustJourneyScreenState();
}

class _AdjustJourneyScreenState extends State<AdjustJourneyScreen> {
  final Color cardColor = const Color(0xFF0F232A);
  final Color panelColor = const Color(0xFF122128);
  final Color accentGreen = const Color(0xFF00C78A);

  // sample selected values (in a real app these would be interactive)
  List<String> goals = ['Gain muscle', 'Improve flexibility'];
  String fitnessLevel = 'Intermediate';
  String weeklySchedule = '4 Days a week';
  List<String> workouts = ['Yoga', 'HIIT', 'Strength Training', 'Cardio'];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AppScreenScaffold(
      title: "Adjust journey",
      appBarActions: [
        IconButton(
          icon: const Icon(Icons.more_vert_rounded),
          onPressed: () {},
        )
      ],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const VSpace(height: 20),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  // Main rounded container
                  Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    margin: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.06),
                    padding: EdgeInsets.symmetric(
                      vertical: MediaQuery.of(context).size.height * 0.01,
                         horizontal: MediaQuery.of(context).size.width * 0.06,
                    ),
                    decoration: ShapeDecoration(
                      color: kWhiteColor5,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(20)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        /// Title
                        Text("Adjust Your Journey".toUpperCase())
                            .extraBold()
                            .fontSize(32)
                            .color(kWhiteColor)
                            .alignText(TextAlign.center)
                            .paddingOnly(top: AppThemeUtil.height(32)),

                        const VSpace(height: 12.0),

                        /// Subtitle
                        Text("These are your personal details helping us curate the right workouts for you. Feel free to adjust them")
                            .regular()
                            .fontSize(16.0)
                            .color(kWhiteColor60)
                            .alignText(TextAlign.center)
                            .paddingOnly(bottom: 16),
                      ],
                    ),
                  ),

                  /// Avatar image on top
                  Positioned(
                    top: 0,
                    child: CircleAvatar(
                      radius: AppThemeUtil.radius(46),
                      backgroundImage: AssetImage(ImageAsset.justGeensProfile),
                    ),
                  ),
                ],
              ),

             VSpace(height: 22),

              // CARD CONTAINER
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader("YOUR FITNESS GOAL"),
                  VSpace(height: 10),
                  _buildChildWithList(goals),
                  VSpace(height: 18),
                  _buildHeader("FITNESS LEVEL"),
                  VSpace(height: 10),
                  _buildInfoTile(fitnessLevel),
                  VSpace(height: 18),

                  _buildHeader("WEEKLY SCHEDULE"),
                  VSpace(height: 10),
                  _buildInfoTile(weeklySchedule),
                  VSpace(height: 18),
                  _buildHeader("TYPES OF WORKOUTS"),
                  VSpace(height: 10),
                  _buildChildWithList(workouts),
                ],
              ),

              VSpace(height: 22),

              // ADJUST BUTTON
              AppPrimaryButton(
                minWidth: double.infinity,
                onPressed: () {
                  // handle adjust action
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Journey adjusted')),
                  );
                },
                text: "Adjust journey",
              ),

             VSpace(height: 20)
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPill(String text, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0D7A60) : Colors.white12,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildInfoTile(String text) {
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
    decoration: BoxDecoration(
    color: kWhiteColor5, // dark card background
    borderRadius: BorderRadius.circular(16),),
      child: Text(
        text
      ).regular().fontSize(16).color(kWhiteColor).alignText(TextAlign.center),
    );
  }

  Widget _buildHeader(String strHeader) {
    return Text(
      strHeader,
    ).extraBold().color(kWhiteColor60).fontSize(20);
  }

  Widget _buildChildWithList(List<String> listOfString) {
    return  Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: kWhiteColor5, // dark card background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: listOfString
            .map(
              (goal) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              goal,
            ).regular().fontSize(16).color(kWhiteColor),
          ),
        )
            .toList(),
      ),
    );
  }
}
