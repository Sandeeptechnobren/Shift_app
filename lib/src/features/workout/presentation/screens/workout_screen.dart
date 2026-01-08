import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/workout/presentation/widgets/workout_content.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../shared_widgets/base/nav_header.dart';
import '../../../../shared_widgets/buttons/app_gradient_button.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../../auth/presentation/view_models/user_view_model.dart';
import '../widgets/workout_actions.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBar: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NavHeader(
            title: 'Workout',
            actions: [
              WorkoutActions(),
              PopupMenuButton<int>(
                color: kPrimary100,
                iconColor: kWhiteColor,
                offset: const Offset(-25, 30),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                onSelected: (value) {
                  // handle menu item click
                  if (value == 1) {
                    AppNavigator.pushNamed(context, AppRoute.workoutSetting);
                  }
                },
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      value: 1,
                      child: Row(
                        children: [
                          Icon(Icons.settings,color: kWhiteColor,),
                          SizedBox(width: 8),
                          Text(
                            "Settings",
                          ).color(kWhiteColor).regular().fontSize(16)
                        ],
                      ),
                    )
                  ];
                },
              ),
            ],
          ),
          !specialUsers.contains((context.read<UserViewModel>().getUser.username).toLowerCase()) ?
          const WorkoutContent().expanded()
              :
          SingleChildScrollView(
            child: Column(
              children: [
                const VSpace(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                      child: Image.asset(
                        ImageAsset.workout,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Container(
                    //   padding: EdgeInsets.symmetric(
                    //     horizontal: AppThemeUtil.width(24),
                    //     vertical: AppThemeUtil.height(12),
                    //   ),
                    //   clipBehavior: Clip.antiAlias,
                    //   decoration: ShapeDecoration(
                    //     color: kBlackColor30,
                    //     shape: RoundedRectangleBorder(
                    //       side: const BorderSide(
                    //         width: 1,
                    //         color: kWhiteColor20,
                    //       ),
                    //       borderRadius: BorderRadius.circular(16),
                    //     ),
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       ZSvgIcon(
                    //         SvgAsset.calendar,
                    //         size: AppThemeUtil.radius(24),
                    //       ),
                    //       const HSpace(width: 10),
                    //       const Text("Coming soon on Premium").extraBold().fontSize(24).color(kWhiteColor),
                    //     ],
                    //   ),
                    // ).position(bottom: 18),
                  ],
                ),
                const VSpace(height: 24),
                const Text('Get fit with Gina').extraBold().fontSize(32).color(kWhiteColor).alignText(TextAlign.center),
                const VSpace(height: 10),
                const Text('Enjoy user-friendly and personalised workout plans fully designed by me to help you achieve your goals, whatever they are.')
                    .regular()
                    .fontSize(16)
                    .color(kWhiteColor60)
                    .alignText(TextAlign.center),
                const VSpace(height: 18),
                AppGradientButton(
                  text: "Start journey",
                  minWidth: double.infinity,
                  onPressed:() {
                    AppNavigator.pushNamed(context, AppRoute.chatGina);
                  }
                  ,
                )
              ],
            ),
          ).paddingSymmetric(horizontal: kWidthPadding).expanded(),
        ],
      ),
    );
  }
}
