import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/shared_widgets/common/app_load_more.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../view_models/group_view_model.dart';
import '../widgets/discoverable_group_loading_effect.dart';
import '../widgets/group_card.dart';
import '../widgets/view_group_modal_content.dart';

class ViewAllGroupsScreen extends StatefulWidget {
  const ViewAllGroupsScreen({super.key});

  @override
  State<ViewAllGroupsScreen> createState() => _ViewAllGroupsScreenState();
}

class _ViewAllGroupsScreenState extends State<ViewAllGroupsScreen> {
  Future<void> _fetchDiscoverableGroups([int pageNumber = 1]) async {
    await context.read<GroupViewModel>().fetchDiscoverableGroups(pageNumber: pageNumber);
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Groups',
      child: BaseView<GroupViewModel>(builder: (context, groupConsumer, child) {
        if (groupConsumer.getComponentLoading('discoverableGroups') && groupConsumer.getDiscoverableGroups.isEmpty) {
          return const DiscoverableGroupLoadingEffect().paddingOnly(left: kWidthPadding, right: kWidthPadding, top: 24);
        }
        return AppLoadMore(
          isFinish: groupConsumer.isDiscoverableGroupsFinish,
          onLoadMore: () async {
            await _fetchDiscoverableGroups(groupConsumer.getDiscoverableGroupMeta.currentPage + 1);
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
              itemCount: groupConsumer.getDiscoverableGroups.length,
              itemBuilder: (context, index) {
                final group = groupConsumer.getDiscoverableGroups[index];
                return GroupCard(
                  group: group,
                  onTap: () {
                    AppDialog.popUpModal(
                      context,
                      modalContent: ViewGroupModalContent(
                        group: group,
                      ),
                    );
                  },
                ).paddingOnly(bottom: 20);
              },
            ),
          ],
        );
      }),
    );
  }
}
