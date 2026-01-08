
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/features/goals/presentation/view_models/goal_view_model.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/sliders/zcarousel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';

class SetGoalsModalContent extends StatefulWidget {
  const SetGoalsModalContent({
    super.key,
    this.hasClose = true,
  });

  final bool hasClose;

  @override
  State<SetGoalsModalContent> createState() => _SetGoalsModalContentState();
}

class _SetGoalsModalContentState extends State<SetGoalsModalContent> {

  List<int> numbers = [];
  int selectedNumber = 0;

  @override
  void initState() {
    numbers = HelperUtil.getStepGoalList;
    selectedNumber = numbers[9];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: widget.hasClose? 'SET STEPS GOAL' : null,
      titleWidget: !widget.hasClose? const Text('SET STEPS GOAL').extraBold().fontSize(36.0).color(kWhiteColor).letterSpacing(-1.1).paddingOnly(left: 16.0, right: 16.0, top: 12.0)
        : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Experts recommend walking ${numbers[9].toString().toCurrencyFormat} steps a day for a healthy lifestyle.').regular().fontSize(16).color(kWhiteColor.withOpacity(0.6)),

          const VSpace(height: 20.0),

          Container(
            height: AppThemeUtil.height(277),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment(-0.00, -1.00),
                end: Alignment(0, 1),
                colors: [Color(0x1E00CBA0), Color(0x00233849)],
              ),
              borderRadius: BorderRadius.circular(AppThemeUtil.radius(1000))
            ),
            child: Stack(
              children: [
                Container(
                  height: AppThemeUtil.height(68),
                  width: AppThemeUtil.width(200),
                  decoration: BoxDecoration(
                      color: const Color(0xFF233849),
                      border: Border.all(color: kBorderColor),
                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                  ),
                ).alignCenter(),
                ZCarousel(
                  scrollDirection: Axis.vertical,
                  enableInfiniteScroll: false,
                  height: AppThemeUtil.height(277),
                  itemCount: numbers.length,
                  initialPage: 9,
                  viewportFraction: 0.3,
                  itemBuilder: (context, index, itx){
                    return Text('${numbers[index]}').bold().fontSize(24.0).color(kWhiteColor).alignCenter();
                  },
                  onPageChanged: (index, reason){
                    selectedNumber = numbers[index];
                  },
                ),
              ],
            ),
          ),

          const VSpace(height: 48.0),
          AppPrimaryButton(
            text: 'Confirm',
            onPressed: () async{
              await context.read<GoalViewModel>().setGoals(
                context,
                requestBody: {
                  "goal": '$selectedNumber',
                },
              );
            },
            minWidth: double.infinity,
          ),
        ],
      )
    );
  }

}
