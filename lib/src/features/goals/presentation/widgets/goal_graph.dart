
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/text_style.dart';
import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/goals/presentation/view_models/goal_view_model.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/graphs/app_bar_graph.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/common/zloading.dart';
import 'select_month_modal_content.dart';

class GoalGraph extends StatefulWidget {
  const GoalGraph({super.key});

  @override
  State<GoalGraph> createState() => _GoalGraphState();
}

class _GoalGraphState extends State<GoalGraph> {
  final _pageController = PageController(initialPage: 0);

  final selectedMonth = ValueNotifier<String>(DateTime.now().format('MMMM'));
  final currentIndex = ValueNotifier<int>(0);


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppThemeUtil.radius(16)),
      decoration: ShapeDecoration(
        color: kWhiteColor5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.only(
                  left: AppThemeUtil.width(12.0),
                  right: AppThemeUtil.width(8.0),
                  top: AppThemeUtil.height(8.0),
                  bottom: AppThemeUtil.height(8.0),
                ),
                decoration: BoxDecoration(
                  color: kWhiteColor10,
                  borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                ),
                child: Row(
                  children: [
                    ZSvgIcon(
                      SvgAsset.calendar,
                      size: AppThemeUtil.radius(18),
                    ),
                    const HSpace(width: 8.0),
                    ValueListenableBuilder<String>(
                      valueListenable: selectedMonth,
                      builder: (context, selectedMonthValue, child) {
                        return Text(selectedMonthValue).medium().fontSize(16.0).color(kWhiteColor).letterSpacing(-0.32);
                      }
                    ),
                    const HSpace(width: 8.0),
                    ZSvgIcon(
                      SvgAsset.altArrowDown,
                      size: AppThemeUtil.radius(21),
                    ),
                  ],
                ),
              ).onPressed(() async{
                // if(context.read<UserViewModel>().getUser.hasActiveSubscription != true){
                //   AppNavigator.pushNamed(context, AppRoute.subscriptionScreen);
                //   return;
                // }
                final result = await AppDialog.popUpModal(
                  context,
                  modalContent: SelectMonthModalContent(
                    selectedMonth: selectedMonth.value,
                  ),
                );

                if(result != null){
                  selectedMonth.value = result['month'];
                  if(!context.mounted) return;
                  await context.read<GoalViewModel>().fetchUserAnalytics(result['number']);
                }
              }),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(AppThemeUtil.radius(8)),
                    decoration: const BoxDecoration(
                      color: kWhiteColor10,
                      shape: BoxShape.circle,
                    ),
                    child: ZSvgIcon(
                      SvgAsset.altArrowLeft,
                      size: AppThemeUtil.radius(16),
                      color: kWhiteColor,
                    ),
                  ).onPressed(_goToPreviousPage),
                  const HSpace(width: 12),
                  BaseView<GoalViewModel>(
                    builder: (context, goalConsumer, child) {
                      return ValueListenableBuilder<int>(
                        valueListenable: currentIndex,
                        builder: (context, currentIndexValue, child) => RichText(
                          text: TextSpan(
                              text: '${goalConsumer.getTotalWeeklyTotalSteps(currentIndexValue).toString().toCurrencyFormat}\n',
                              style: kSemiBoldFontStyle.copyWith(
                                  fontSize: AppThemeUtil.fontSize(12),
                                  color: kWhiteColor,
                                  height: AppThemeUtil.getLineHeight(16, 12)
                              ),
                              children: [
                                TextSpan(
                                  text: 'Steps',
                                  style: kRegularFontStyle.copyWith(
                                    fontSize: AppThemeUtil.fontSize(12),
                                    color: kWhiteColor50,
                                  ),
                                ),
                              ]
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                  ),
                  const HSpace(width: 12),
                  Container(
                    padding: EdgeInsets.all(AppThemeUtil.radius(8)),
                    decoration: const BoxDecoration(
                      color: kWhiteColor10,
                      shape: BoxShape.circle,
                    ),
                    child: ZSvgIcon(
                      SvgAsset.altArrowRight,
                      size: AppThemeUtil.radius(16),
                      color: kWhiteColor,
                    ),
                  ).onPressed(_goToNextPage),
                ],
              ),
            ],
          ).paddingSymmetric(horizontal: 16),
          const VSpace(height: 20.0),
          BaseView<GoalViewModel>(
              builder: (context, goalConsumer, child) {
              return Stack(
                children: [
                  SizedBox(
                    height: AppThemeUtil.height(250),
                    width: double.infinity,
                    child: PageView(
                      scrollDirection: Axis.horizontal,
                      controller: _pageController,
                      children: List.generate(goalConsumer.getStatistics.monthlyAnalytics.length, (index) {
                        final List<Map<String, dynamic>> data = List.from(goalConsumer.getStatistics.monthlyAnalytics[index]);
                        return AppBarGraph(
                          dataSource: data.map((obj) => GraphDataSourceModel(
                            x: HelperUtil.getOrdinal(int.parse(DateTime.parse(obj['date']?? DateTime.now().toString()).format('d'))),
                            y: double.parse((obj['steps']?? '0').toString()),
                          ),).toList(),
                          stepGoal: goalConsumer.getStatistics.generalAnalytics.dailyGoal,
                        );
                      }),
                      onPageChanged: (index){
                        currentIndex.value = index;
                      },
                    ),
                  ),
                if(goalConsumer.getComponentLoading('analytics')) SizedBox(
                   height: AppThemeUtil.height(250),
                   width: double.infinity,
                   child: const Center(
                    child: ZLoading(),
                   ),
                 ),
                ],
              );
            }
          ),

        ],
      ),
    );
  }

  void _goToNextPage() {
    if (_pageController.hasClients) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _goToPreviousPage() {
    if (_pageController.hasClients) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }
}
