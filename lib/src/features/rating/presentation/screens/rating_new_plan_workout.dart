import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../../shared_widgets/modals/new_question_model_content.dart';

class RatingNewPlanWorkoutScreen extends StatefulWidget {
  const RatingNewPlanWorkoutScreen({super.key});

  @override
  State<RatingNewPlanWorkoutScreen> createState() =>
      _RatingNewPlanWorkoutScreenState();
}

class _RatingNewPlanWorkoutScreenState
    extends State<RatingNewPlanWorkoutScreen> {
  List<Map<String, String>> newPlanData = [
    {"name": "Incline Push-ups", "value": "10"},
    {"name": "Pile Squats", "value": "x8"},
    {"name": "Push-ups", "value": "x5"},
    {"name": "Wide Arm Push-ups", "value": "x8"},
    {"name": "Heel Touch", "value": "x5"},
    {"name": "Plank", "value": "30s"},
    {"name": "Jumping Jacks", "value": "x10"},
    {"name": "Pile Squats", "value": "X8"},
  ];

  List<Map<String, String>> oldPlanData = [
    {"name": "Incline Push-ups", "value": "20"},
    {"name": "Pile Squats", "value": "x12"},
    {"name": "Push-ups", "value": "x10"},
    {"name": "Wide Arm Push-ups", "value": "x20"},
    {"name": "Heel Touch", "value": "x10"},
    {"name": "Plank", "value": "1 min"},
    {"name": "Jumping Jacks", "value": "x20"},
    {"name": "Pile Squats", "value": "x12"},
  ];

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
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const VSpace(height: 20),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  // Main rounded container
                  Container(
                    //  width: MediaQuery.of(context).size.width * 0.9,
                    margin: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * 0.06),
                    padding: EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 20,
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
                        Text("I’ve got you")
                            .extraBold()
                            .fontSize(24)
                            .color(kGreenColor)
                            .alignText(TextAlign.center)
                            .paddingOnly(top: AppThemeUtil.height(32)),

                        const VSpace(height: 12.0),

                        /// Subtitle
                        Text("Here’s your new plan for the rest of the week")
                            .regular()
                            .fontSize(20)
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
              const VSpace(height: 20),

              /// ===== OLD PLAN vs NEW PLAN =====
              Column(
                children: [
                  /// HEADER ROW
                  Container(
                    decoration: BoxDecoration(
                      color: kWhiteColor10, // background color for header row
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            "OLD PLAN",
                          )
                              .extraBold()
                              .fontSize(32)
                              .color(kWhiteColor)
                              .alignText(TextAlign.center),
                        ),
                        Expanded(
                          child: Text(
                            "NEW PLAN",
                          )
                              .extraBold()
                              .fontSize(32)
                              .color(kYellowColor)
                              .alignText(TextAlign.center),
                        ),
                      ],
                    ),
                  ),

                  /// BODY (plans data)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kWhiteColor5,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// OLD PLAN column
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children:
                                  _buildPlanItems(oldPlanData, kWhiteColor),
                            ),
                          ),

                          /// Vertical Divider
                          Container(
                            width: 2,
                            color: kWhiteColor5,
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                          ),

                          /// NEW PLAN column
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children:
                                  _buildPlanItems(newPlanData, kYellowColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              VSpace(height: 20),

              /// ===== NOTE / WARNING =====
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kWhiteColor5,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    ZSvgIcon(
                      SvgAsset.alertRateWorkout,
                      size: AppThemeUtil.radius(40),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Please make sure you reduce the weight of your equipment if you use any.",
                      )
                          .regular()
                          .fontSize(14)
                          .letterSpacing(-2.0)
                          .color(kWhiteColor),
                    ),
                  ],
                ),
              ),
              VSpace(height: 20),

              /// ===== Bottom Buttons =====
              Row(
                children: [
                  Expanded(
                    child: AppPrimaryButton(
                      onPressed: () {
                        AppDialog.popUpModal(context,
                            modalContent: NewQuestionModalContent(
                              hasDangerIcon: false,
                              icon: Image.asset(AnimationAsset.delete),
                              title: 'Plan Update',
                              questionText:
                                  'Are you sure you want to cancel this new plan and revert to the old one?',
                              onYesPressed: () async {
                                AppNavigator.pop(context);
                              },
                            ));
                      },
                      text: 'Revert',
                      color: Colors.transparent,
                      textColor: kGreenColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppPrimaryButton(
                      onPressed: () {
                        AppDialog.popUpModal(context,
                            modalContent: NewQuestionModalContent(
                              hasDangerIcon: false,
                              icon: Image.asset(AnimationAsset.delete),
                              title: 'Plan Update'.toUpperCase(),
                              questionText:
                                  'Are you sure you want to use this new plan for the rest of the week?',
                              onYesPressed: () async {
                                AppNavigator.pop(context);
                              },
                            ));
                      },
                      text: 'Update plan',
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

List<Widget> _buildPlanItems(
    List<Map<String, String>> items, Color valueColors) {
  return items
      .map(
        (e) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(e["name"]!).fontSize(14).color(kWhiteColor60).regular(),
              Text(e["value"]!)
                  .fontSize(14)
                  .extraBold()
                  .letterSpacing(-1.1)
                  .color(valueColors),
            ],
          ),
        ),
      )
      .toList();
}
