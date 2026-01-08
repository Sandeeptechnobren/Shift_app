import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/sliders/zcarousel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';

class SetWeightModalContent extends StatefulWidget {
  const SetWeightModalContent({
    super.key,
    this.hasClose = true,
    this.selectedWeight = "",
    required this.isEquipmentWeight
  });

  final bool hasClose;
  final bool isEquipmentWeight;
  final String selectedWeight;

  @override
  State<SetWeightModalContent> createState() => _SetWeightModalContentState();
}

class _SetWeightModalContentState extends State<SetWeightModalContent> {
  List<String> weights = [];
  String selectedWeight = "";

  @override
  void initState() {
    weights = widget.isEquipmentWeight? HelperUtil.getWeightList : HelperUtil.getUserWeightList;
    selectedWeight =  widget.selectedWeight.isEmpty ? weights[9] : widget.selectedWeight;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: widget.hasClose ? 'Weight' : null,
      titleWidget: !widget.hasClose
          ? const Text('Weight')
              .extraBold()
              .fontSize(36.0)
              .color(kWhiteColor)
              .letterSpacing(-1.1)
              .paddingOnly(left: 16.0, right: 16.0, top: 12.0)
          : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.isEquipmentWeight? 'What’s the weight of your equipment?' : 'Update your current weight')
              .regular()
              .fontSize(16)
              .color(kWhiteColor60),
          const VSpace(height: 20.0),
          Container(
            height: AppThemeUtil.height(277),
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment(-0.00, -1.00),
                  end: Alignment(0, 1),
                  colors: [Color(0x1E00CBA0), Color(0x00233849)],
                ),
                borderRadius: BorderRadius.circular(AppThemeUtil.radius(1000))),
            child: Stack(
              children: [
                Container(
                  height: AppThemeUtil.height(68),
                  width: AppThemeUtil.width(200),
                  decoration: BoxDecoration(
                      color: const Color(0xFF233849),
                      border: Border.all(color: kBorderColor),
                      borderRadius:
                          BorderRadius.circular(AppThemeUtil.radius(100))),
                ).alignCenter(),
                ZCarousel(
                  scrollDirection: Axis.vertical,
                  enableInfiniteScroll: false,
                  height: AppThemeUtil.height(277),
                  itemCount: weights.length,
                  initialPage: weights.indexOf(selectedWeight),
                  viewportFraction: 0.3,
                  itemBuilder: (context, index, itx) {
                    return Text('${weights[index]}')
                        .bold()
                        .fontSize(24.0)
                        .color(kWhiteColor)
                        .alignCenter();
                  },
                  onPageChanged: (index, reason) {
                    selectedWeight = weights[index];
                  },
                ),
              ],
            ),
          ),
          const VSpace(height: 48.0),
          AppPrimaryButton(
            text: 'Confirm',
            onPressed: () async {
              Navigator.of(context).pop(selectedWeight);
              // await context.read<GoalViewModel>().setGoals(
              //   context,
              //   requestBody: {
              //     "goal": '$selectedWeight',
              //   },
              // );
            },
            minWidth: double.infinity,
          ),
        ],
      ),
    );
  }
}
