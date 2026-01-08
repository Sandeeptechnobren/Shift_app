
import 'package:fitness/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../core/constants/text_style.dart';
import '../../../core/utils/app_theme_util.dart';

class AppBarGraph extends StatelessWidget {
  const AppBarGraph({
    super.key,
    required this.dataSource,
    this.height,
    this.maximum,
    this.stepGoal = 0,
  });

  final List<GraphDataSourceModel> dataSource;
  final double? height;
  final double? maximum;
  final int stepGoal;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:AppThemeUtil.height(height?? 260),
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        primaryXAxis: CategoryAxis(
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          labelIntersectAction: AxisLabelIntersectAction.hide,
          autoScrollingMode: AutoScrollingMode.start,
          labelStyle: kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(12),
            color: AppThemeUtil.getThemeColor(kWhiteColor),
          ),
        ),
        primaryYAxis: NumericAxis(
          labelIntersectAction: AxisLabelIntersectAction.hide,
          enableAutoIntervalOnZooming: false,
          axisLine: const AxisLine(width: 0),
          labelFormat: '{value}',
          numberFormat: NumberFormat.compact(),
          majorTickLines: const MajorTickLines(size: 0),
          majorGridLines: MajorGridLines(
            width: 1.0,
            color: AppThemeUtil.getThemeColor(kBorderColor),
            dashArray: const [1, 1, 1, 1],
          ),
          maximum: maximum,
          labelStyle:  kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(12),
            color: AppThemeUtil.getThemeColor(kWhiteColor),
          ),
        ),
        series: [
          ColumnSeries<GraphDataSourceModel, String>(
            dataSource: dataSource,
            xValueMapper: (expenses, _) => expenses.x,
            yValueMapper: (expenses, _) => expenses.y,
            pointColorMapper: (expenses, _) => expenses.y >= stepGoal ? kGreenColor : const Color(0xFF4B5963),
            // gradient: LinearGradient(
            //   begin: const Alignment(0.00, -1.00),
            //   end: const Alignment(0, 1),
            //   colors: hitGoal ? const [Color(0xFF30BB9D), Color(0xFF4B5963)] : const [Color(0xFF4B5963), Color(0xFF4B5963)],
            // ),
            selectionBehavior: SelectionBehavior(
              enable: true,
              selectedColor: kGreenColor,
              unselectedColor: kError600,
              unselectedOpacity: 1.0,
              toggleSelection: true,
            ),
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
            spacing: 0.5,
          ),
        ],
        tooltipBehavior: TooltipBehavior(
            enable: true,
            header: '',
            canShowMarker: false,
            color: kPrimaryBlack,
            textStyle: kRegularFontStyle.copyWith(
              color: AppThemeUtil.getThemeColor(kWhiteColor),
              fontSize: AppThemeUtil.fontSize(12),
            ),
            format: 'point.y'
        ),
      ),
    );
  }
}

class GraphDataSourceModel{
  String x;
  double y;

  GraphDataSourceModel({
    required this.x,
    required this.y,
  });
}