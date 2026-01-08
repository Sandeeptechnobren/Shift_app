import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/center_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../shared_widgets/common/linear_percent_indicator.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/modals/new_question_model_content.dart';

class FitnessJourneyScreen extends StatefulWidget {
  const FitnessJourneyScreen({super.key});

  @override
  State<FitnessJourneyScreen> createState() => _FitnessJourneyScreenState();
}

class _FitnessJourneyScreenState extends State<FitnessJourneyScreen> {
  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Fitness journey",
      appBarActions: [
        PopupMenuButton<int>(
          color: kPrimary100,
          offset: const Offset(-25, 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          onSelected: (value) {
            // handle menu item click
            if (value == 1) {
              AppDialog.popUpModal(context,
                  modalContent: NewQuestionModalContent(
                    hasDangerIcon: false,
                    icon: Image.asset(AnimationAsset.delete),
                    title: 'RESTART PLAN?',
                    questionText: 'Are you sure you want to start over.',
                    onYesPressed: () async {
                      AppNavigator.pop(context);
                      //Restart plan API
                      AppDialog.loadingDialog(context,
                          text: "CLEARING PROGRESS");
                      await Future.delayed(Duration(seconds: 12));
                      if (context.mounted) {
                        AppNavigator.pop(context);
                      } // Clear the Dialog
                    },
                  ));
            } else if (value == 2) {
              AppNavigator.pushNamed(context, AppRoute.adjustJourney);
            }
          },
          itemBuilder: (BuildContext context) {
            return [
              const PopupMenuItem(
                value: 1,
                child: Row(
                  children: [
                    Icon(Icons.refresh),
                    SizedBox(width: 8),
                    Text(
                      "Restart Plan",
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 2,
                child: Row(
                  children: [
                    Icon(Icons.calendar_month),
                    SizedBox(width: 8),
                    Text(
                      "Adjust journey",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              )
            ];
          },
        )
      ],
      child: ListView(
        children: [
          Container(
            width: double.infinity,
            height: AppThemeUtil.height(210),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(ImageAsset.fitnessImage),
                    fit: BoxFit.cover)),
          ),
          const VSpace(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Phase 1").extraBold().fontSize(20).color(kWhiteColor),
              Container(
                height: AppThemeUtil.height(32),
                padding: EdgeInsets.symmetric(
                    horizontal: AppThemeUtil.width(12),
                    vertical: AppThemeUtil.width(8)),
                decoration: ShapeDecoration(
                  color: kWhiteColor.withOpacity(0.05000000074505806),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppThemeUtil.radius(100)),
                  ),
                ),
                child: const Text(
                  'Ends on 26th September 2024',
                )
                    .medium()
                    .fontSize(12)
                    .letterSpacing(-0.60)
                    .color(kGreenColor)
                    .toCenter(),
              )
            ],
          ).paddingSymmetric(
            horizontal: kWidthPadding,
          ),
          const VSpace(height: 16),
          LinearPercentIndicator(
            lineHeight: AppThemeUtil.height(20),
            barRadius: Radius.circular(AppThemeUtil.radius(100)),
            percent: 0,
            progressColor: kYellowColor,
            backgroundColor: kWhiteColor.withOpacity(0.10),
            width: AppThemeUtil.width(372),
            padding: EdgeInsets.zero,
            center: Text(
              "0%",
              style: TextStyle(
                color: kBlackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ).paddingSymmetric(
            horizontal: kWidthPadding,
          ),
          const VSpace(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              color: kWhiteColor10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Week 1',
                    ).extraBold().fontSize(20).color(kWhiteColor),
                    Row(
                      children: [
                        ZSvgIcon(
                          SvgAsset.clock,
                          size: AppThemeUtil.radius(16),
                          color: kWhiteColor,
                        ),
                        const HSpace(width: 4),
                        const Text(
                          '8th - 14th July',
                        )
                            .extraBold()
                            .fontSize(12)
                            .letterSpacing(-0.13)
                            .color(kWhiteColor),
                      ],
                    )
                  ],
                ),
                const VSpace(height: 12),
                const SizedBox(
                  width: 325,
                  child: Divider(
                    height: 0,
                    color: kWhiteColor5,
                  ),
                ),
                const VSpace(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    4,
                    (index) => Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: AppThemeUtil.width(6)),
                      height: AppThemeUtil.height(40),
                      width: AppThemeUtil.width(70),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFF3F4E58),
                          borderRadius:
                              BorderRadius.circular(AppThemeUtil.radius(32))),
                      child: Text((index + 1).toString())
                          .semiBold()
                          .fontSize(14)
                          .color(kWhiteColor),
                    ).onPressed(() {
                      AppNavigator.pushNamed(context, AppRoute.dayWorkoutScreen,
                          extra: index + 1);
                    }).flexible(),
                  ),
                )
              ],
            ),
          ).paddingSymmetric(
            horizontal: kWidthPadding,
          ),
          //Week 2 Onwaards remove this below when real data is recived and use ListBuilder instead of List()
          VSpace(height: 32),
          Opacity(
            opacity: 0.5,
            child: AbsorbPointer(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: ShapeDecoration(
                  color: kWhiteColor10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: AppThemeUtil.width(6)),
                                height: AppThemeUtil.height(40),
                                width: AppThemeUtil.width(60),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.amber.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(
                                        AppThemeUtil.radius(32))),
                                child: const Icon(Icons.lock,
                                    size: 18, color: Colors.amber)),
                            const HSpace(width: 6),
                            const Text(
                              'Week 2',
                            ).extraBold().fontSize(20).color(kWhiteColor40),
                          ],
                        ),
                        Row(
                          children: [
                            ZSvgIcon(
                              SvgAsset.clock,
                              size: AppThemeUtil.radius(16),
                              color: kWhiteColor,
                            ),
                            const HSpace(width: 4),
                            const Text(
                              '15th - 21th July',
                            )
                                .extraBold()
                                .fontSize(12)
                                .letterSpacing(-0.13)
                                .color(kWhiteColor40),
                          ],
                        )
                      ],
                    ),
                    const VSpace(height: 12),
                    const SizedBox(
                      width: 325,
                      child: Divider(
                        height: 0,
                        color: kWhiteColor5,
                      ),
                    ),
                    const VSpace(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        4,
                        (index) => Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: AppThemeUtil.width(6)),
                          height: AppThemeUtil.height(40),
                          width: AppThemeUtil.width(70),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: const Color(0xFF3F4E58),
                              borderRadius: BorderRadius.circular(
                                  AppThemeUtil.radius(32))),
                          child: Text((index + 1).toString())
                              .semiBold()
                              .fontSize(14)
                              .color(kWhiteColor40),
                        ).onPressed(() {
                          AppNavigator.pushNamed(
                              context, AppRoute.dayWorkoutScreen,
                              extra: index + 1);
                        }).flexible(),
                      ),
                    )
                  ],
                ),
              ).paddingSymmetric(
                horizontal: kWidthPadding,
              ),
            ),
          ),
          VSpace(height: 32),
          Opacity(
            opacity: 0.5,
            child: AbsorbPointer(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: ShapeDecoration(
                  color: kWhiteColor10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: AppThemeUtil.width(6)),
                                height: AppThemeUtil.height(40),
                                width: AppThemeUtil.width(60),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.amber.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(
                                        AppThemeUtil.radius(32))),
                                child: const Icon(Icons.lock,
                                    size: 18, color: Colors.amber)),
                            const SizedBox(width: 6),
                            const Text(
                              'Week 3',
                            ).extraBold().fontSize(20).color(kWhiteColor40),
                          ],
                        ),
                        Row(
                          children: [
                            ZSvgIcon(
                              SvgAsset.clock,
                              size: AppThemeUtil.radius(16),
                              color: kWhiteColor,
                            ),
                            const HSpace(width: 4),
                            const Text(
                              '15th - 21th July',
                            )
                                .extraBold()
                                .fontSize(12)
                                .letterSpacing(-0.13)
                                .color(kWhiteColor40),
                          ],
                        )
                      ],
                    ),
                    const VSpace(height: 12),
                    const SizedBox(
                      width: 325,
                      child: Divider(
                        height: 0,
                        color: kWhiteColor5,
                      ),
                    ),
                    const VSpace(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        4,
                        (index) => Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: AppThemeUtil.width(6)),
                          height: AppThemeUtil.height(40),
                          width: AppThemeUtil.width(70),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: const Color(0xFF3F4E58),
                              borderRadius: BorderRadius.circular(
                                  AppThemeUtil.radius(32))),
                          child: Text((index + 1).toString())
                              .semiBold()
                              .fontSize(14)
                              .color(kWhiteColor40),
                        ).onPressed(() {
                          AppNavigator.pushNamed(
                              context, AppRoute.dayWorkoutScreen,
                              extra: index + 1);
                        }).flexible(),
                      ),
                    )
                  ],
                ),
              ).paddingSymmetric(
                horizontal: kWidthPadding,
              ),
            ),
          ),
          VSpace(height: 32),
          Opacity(
            opacity: 0.5,
            child: AbsorbPointer(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: ShapeDecoration(
                  color: kWhiteColor10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: AppThemeUtil.width(6)),
                                height: AppThemeUtil.height(40),
                                width: AppThemeUtil.width(60),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.amber.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(
                                        AppThemeUtil.radius(32))),
                                child: const Icon(Icons.lock,
                                    size: 18, color: Colors.amber)),
                            const SizedBox(width: 6),
                            const Text(
                              'Week 4',
                            ).extraBold().fontSize(20).color(kWhiteColor40),
                          ],
                        ),
                        Row(
                          children: [
                            ZSvgIcon(
                              SvgAsset.clock,
                              size: AppThemeUtil.radius(16),
                              color: kWhiteColor,
                            ),
                            const HSpace(width: 4),
                            const Text(
                              '15th - 21th July',
                            )
                                .extraBold()
                                .fontSize(12)
                                .letterSpacing(-0.13)
                                .color(kWhiteColor40),
                          ],
                        )
                      ],
                    ),
                    const VSpace(height: 12),
                    const SizedBox(
                      width: 325,
                      child: Divider(
                        height: 0,
                        color: kWhiteColor5,
                      ),
                    ),
                    const VSpace(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        4,
                        (index) => Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: AppThemeUtil.width(6)),
                          height: AppThemeUtil.height(40),
                          width: AppThemeUtil.width(70),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: const Color(0xFF3F4E58),
                              borderRadius: BorderRadius.circular(
                                  AppThemeUtil.radius(32))),
                          child: Text((index + 1).toString())
                              .semiBold()
                              .fontSize(14)
                              .color(kWhiteColor40),
                        ).onPressed(() {
                          AppNavigator.pushNamed(
                              context, AppRoute.dayWorkoutScreen,
                              extra: index + 1);
                        }).flexible(),
                      ),
                    )
                  ],
                ),
              ).paddingSymmetric(
                horizontal: kWidthPadding,
              ),
            ),
          )
        ],
      ),
    );
  }
}
