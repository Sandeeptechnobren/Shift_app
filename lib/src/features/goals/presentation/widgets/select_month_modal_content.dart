
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/sliders/zcarousel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../../core/routing/app_navigator.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';

class SelectMonthModalContent extends StatefulWidget {
  const SelectMonthModalContent({
    super.key,
    required this.selectedMonth,
  });

  final String selectedMonth;


  @override
  State<SelectMonthModalContent> createState() => _SelectMonthModalContentState();
}

class _SelectMonthModalContentState extends State<SelectMonthModalContent> {

  List<Map<int, dynamic>> months = [
    {1: 'January'},
    {2: 'February'},
    {3: 'March'},
    {4: 'April'},
    {5: 'May'},
    {6: 'June'},
    {7: 'July'},
    {8: 'August'},
    {9: 'September'},
    {10: 'October'},
    {11: 'November'},
    {12: 'December'},
  ];
  String selectedMonth = '';

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      selectedMonth = widget.selectedMonth;
    });
    super.initState();
  }

  int findMonthIndex(String month) {
    for (int i = 0; i < months.length; i++) {
      if (months[i].containsValue(month)) {
        return i;
      }
    }
    return 0;
  }


  @override
  Widget build(BuildContext context) {
    final initialPage = findMonthIndex(widget.selectedMonth);
    return PopupModalBody(
      title: 'SET MONTH',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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
                  itemCount: months.length,
                  initialPage: initialPage,
                  viewportFraction: 0.3,
                  itemBuilder: (context, index, itx){
                    return Text(months[index][index+1]).bold().fontSize(24.0).color(kWhiteColor).alignCenter();
                  },
                  onPageChanged: (index, reason){
                    selectedMonth = months[index][index+1];
                  },
                ),

              ],
            ),
          ),

          const VSpace(height: 48.0),
          AppPrimaryButton(
            text: 'Confirm',
            onPressed: (){
              AppNavigator.pop(context, {
                'month': selectedMonth,
                'number': (findMonthIndex(selectedMonth) + 1).toString(),
              });
            },
            minWidth: double.infinity,
          ),
        ],
      )
    );
  }
}
