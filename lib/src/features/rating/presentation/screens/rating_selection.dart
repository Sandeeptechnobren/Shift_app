import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../shared_widgets/common/v_space.dart';

class RatingSelectionForWorkout extends StatefulWidget {
  String? strQuestion;

  RatingSelectionForWorkout({super.key, this.strQuestion});

  @override
  State<RatingSelectionForWorkout> createState() =>
      _RatingSelectionForWorkoutState();
}

class _RatingSelectionForWorkoutState extends State<RatingSelectionForWorkout> {
  String? selectedOption;
  final List<String> options = [
    "Keep it the same",
    "Just a little easier",
    "Make it way easier",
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
                  width: MediaQuery.of(context).size.width * 0.9,
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.06),
                  padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.03,
                 //   horizontal: MediaQuery.of(context).size.width * 0.06,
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
                      Text("“${widget.strQuestion}?”")
                          .extraBold()
                          .fontSize(32)
                          .color(kGreenColor)
                          .alignText(TextAlign.center)
                          .paddingOnly(top: AppThemeUtil.height(32)),

                      const VSpace(height: 12.0),

                      /// Subtitle
                      Text("Okay, Let’s prepare an easier plan for you")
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
            const VSpace(height: 40),
            Expanded(
              child: Column(
                children: [
                  Text(
                    "SELECT NEW PLAN",
                  ).fontSize(20).extraBold().color(kWhiteColor60),
                  const VSpace(height: 10),

                  /// Options
                  ...options.map((option) => GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedOption = option;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: kWhiteColor5,
                            borderRadius:
                                BorderRadius.circular(AppThemeUtil.radius(12)),
                            border: Border.all(
                                color: selectedOption == option
                                    ? kGreenColor40
                                    : kPrimaryColor,
                                width: 1),
                          ),
                          child: Center(
                            child: Text(
                              option,
                            ).fontSize(16).regular().color(kWhiteColor60),
                          ),
                        ),
                      )),
                ],
              ),
            ),
            /// Submit button
            AppPrimaryButton(
              onPressed: selectedOption == null
                  ? null
                  : () async {
                      // AppDialog.loadingDialog(context, text: "ADJUSTING PLAN");
                      // await Future.delayed(Duration(seconds: 10));
                      if (context.mounted) {
                    //    AppNavigator.pop(context);
                        AppNavigator.pushNamed(
                          context,
                          AppRoute.rateNewPlanWorkout,
                        );
                      }
                      print("Selected: $selectedOption");
                    },
              color: kGreenColor,
              textColor: kPrimaryBlack,
              text: "Submit",
              minWidth: double.infinity,
            ),
            const VSpace(height: 16),
          ],
        ),
      ),
    );
  }
}
