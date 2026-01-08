import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared_widgets/common/app_load_more.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../widgets/sprint_card.dart';

class LeaderBoardTabView extends StatefulWidget {
  const LeaderBoardTabView({
    super.key,
    required this.groupId,
  });
  final String groupId;

  @override
  State<LeaderBoardTabView> createState() => _LeaderBoardTabViewState();
}

class _LeaderBoardTabViewState extends State<LeaderBoardTabView> {
  final filter = ValueNotifier<String>('today');

  @override
  void initState() {
    context.read<GroupViewModel>().watchLeaderBoardChanges();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BaseView<GroupViewModel>(
          builder: (context, consumer, child) {
            if (consumer.getComponentLoading('groupLeaderboard') && consumer.getCurrentGroupLeaderboardMembers.isEmpty) {
              return SizedBox(
                height: MediaQuery.of(context).size.height * 0.25,
                child: const Center(child: ZLoading()),
              );
            }
            return AppLoadMore(
              isFinish: consumer.isLeaderboardMembersFinish,
              onLoadMore: () => _fetchGroupMembers(consumer.getGroupLeaderboardMemberMeta.currentPage + 1),
              children: [
                const VSpace(height: 32.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Members').medium().fontSize(16).color(kWhiteColor40),
                    // AppButtonDropdown(
                    //   width: 126,
                    //   customButton: ValueListenableBuilder<String>(
                    //       valueListenable: filter,
                    //       builder: (context, filterValue, child) {
                    //         return Container(
                    //           padding: EdgeInsets.only(
                    //             left: AppThemeUtil.width(12),
                    //             right: AppThemeUtil.width(8),
                    //             top: AppThemeUtil.height(8),
                    //             bottom: AppThemeUtil.height(8),
                    //           ),
                    //           decoration: BoxDecoration(
                    //               color: kWhiteColor.withOpacity(0.05),
                    //               borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))
                    //           ),
                    //           child: Row(
                    //             children: [
                    //               ZSvgIcon(
                    //                 SvgAsset.calendar,
                    //                 size: AppThemeUtil.radius(24),
                    //                 color: kWhiteColor,
                    //               ),
                    //               const HSpace(width: 10),
                    //               Text(filterValue).medium().color(kWhiteColor).fontSize(16.0),
                    //               const HSpace(width: 10),
                    //               ZSvgIcon(
                    //                 SvgAsset.altArrowDown,
                    //                 size: AppThemeUtil.radius(24),
                    //                 color: kWhiteColor,
                    //               ),
                    //             ],
                    //           ),
                    //         );
                    //       }
                    //   ),
                    //   onChanged: (item){
                    //     filter.value = item?.label?? '';
                    //   },
                    //   listItems: [
                    //     DropdownItemModel(value: 'today', label: 'Today'),
                    //     DropdownItemModel(value: 'yesterday', label: 'Yesterday'),
                    //     DropdownItemModel(value: 'this month', label: 'This month'),
                    //   ],
                    // ),
                  ],
                ),
                const VSpace(height: 16.0),
                ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  itemCount: consumer.getCurrentGroupLeaderboardMembers.length,
                  itemBuilder: (context, index) {
                    final member = consumer.getCurrentGroupLeaderboardMembers[index];
                    return SprintCard(
                      position: index + 1,
                      type: CardType.groups,
                      friend: member,
                    ).paddingOnly(bottom: 8);
                  },
                ),
              ],
            );
          },
        ).expanded(),
      ],
    ).paddingSymmetric(horizontal: kWidthPadding);
  }

  Future<void> _fetchGroupMembers([int pageNumber=1]) async {
    await context.read<GroupViewModel>().getGroupMembersWith(groupId: widget.groupId, pageNumber: pageNumber);
  }
}
