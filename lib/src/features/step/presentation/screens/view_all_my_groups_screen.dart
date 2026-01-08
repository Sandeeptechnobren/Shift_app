import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/routing/app_route.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/app_load_more.dart';
import '../view_models/group_view_model.dart';
import '../widgets/group_card.dart';

class ViewAllMyGroupsScreen extends StatefulWidget {
  const ViewAllMyGroupsScreen({super.key});

  @override
  State<ViewAllMyGroupsScreen> createState() => _ViewAllMyGroupsScreenState();
}

class _ViewAllMyGroupsScreenState extends State<ViewAllMyGroupsScreen> {
  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'My Groups',
      child: BaseView<GroupViewModel>(builder: (context, groupConsumer, child) {
        return AppLoadMore(
          isFinish: groupConsumer.isMyGroupsFinish,
          onLoadMore: () async {
            await _fetchMoreMyGroups(groupConsumer.getMyGroupsMeta.currentPage + 1);
          },
          children: [
            ListView.builder(
              primary: false,
              shrinkWrap: true,
              padding: EdgeInsets.only(
                top: AppThemeUtil.height(18),
                left: AppThemeUtil.width(kWidthPadding),
                right: AppThemeUtil.width(kWidthPadding),
                bottom: AppThemeUtil.height(kWidthPadding),
              ),
              itemCount: groupConsumer.getMyGroups.length,
              itemBuilder: (context, index) {
                final group = groupConsumer.getMyGroups[index];
                return GroupCard(
                  group: group,
                  myGroups: true,
                  onTap: () {
                    AppNavigator.pushNamed(context, AppRoute.groupDetailScreen, extra: group);
                  },
                ).paddingOnly(bottom: 20);
              },
            ),
          ],
        );
      }),
    );
  }

  Future<void> _fetchMoreMyGroups([int pageNumber = 1]) {
    return context.read<GroupViewModel>().fetchMyGroups(pageNumber: pageNumber);
  }
}
