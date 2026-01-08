import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/utils/share_link_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_icon_text_button.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/common.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../domain/groups/group_model.dart';
import '../widgets/group_avatar.dart';
import '../widgets/group_tab_switcher.dart';
import 'about_tab_view.dart';
import 'leaderboard_tab_view.dart';

class GroupDetailScreen extends StatefulWidget {
  const GroupDetailScreen({
    super.key,
    required this.group,
  });

  final GroupModel group;

  @override
  State<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends State<GroupDetailScreen> with TickerProviderStateMixin {
  late TabController _controller;

  @override
  void initState() {
    _controller = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<GroupViewModel>().getGroupMembersWith(groupId: widget.group.id);
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    return AppScreenScaffold(
      backgroundColor: kPrimary300,
      title: group.name,
      child: NestedScrollView(
        headerSliverBuilder: (context, _) {
          return [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppThemeUtil.width(kWidthPadding)),
                    child: Column(
                      children: [
                        const VSpace(height: 16),
                        NetworkImageView(
                          imageUrl: group.imageUrl,
                          width: double.infinity,
                          height: AppThemeUtil.height(180),
                          radius: 16,
                        ),
                        const VSpace(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BaseView<GroupViewModel>(
                              builder: (context, consumer, child) => GroupAvatar(
                                itemCount: consumer.getCurrentGroupLeaderboardMembers.length,
                                counterText: '+${HelperUtil.formatNumber(consumer.getCurrentGroupLeaderboardMembers.length)}',
                              ),
                            ),
                            if (group.creator.id == context.read<UserViewModel>().getUser.id)
                              AppIconTextButton(
                                onPressed: () {
                                  ShareLinkUtil().shareTextToSocial(context, subject: "Exclusive Group Invite", text: group.inviteLink);
                                },
                                text: 'Invite',
                                color: kGreenColor,
                                icon: ZSvgIcon(
                                  SvgAsset.share,
                                  size: AppThemeUtil.radius(16),
                                  color: kPrimaryBlack,
                                ),
                                textColor: kPrimaryBlack,
                                fontSize: 16,
                                height: 40,
                                minWidth: 99,
                                mainAxisSize: MainAxisSize.min,
                              ),
                          ],
                        ),
                        const VSpace(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ];
        },
        body: Column(
          children: <Widget>[
            GroupTabSwitcher(
              controller: _controller,
              tabs: const [
                Text("Leaderboard"),
                Text("About"),
              ],
            ),
            ColoredBox(
              color: kPrimaryColor,
              child: TabBarView(
                controller: _controller,
                children: [
                  LeaderBoardTabView(groupId: widget.group.id),
                  AboutTabView(group: group),
                ],
              ),
            ).expanded(),
          ],
        ),
      ),
    );
  }
}
