import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/text_style.dart';
import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/position_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/common/app_list_tile.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../domain/friends/friend_model.dart';

class SprintCard extends StatelessWidget {
  const SprintCard({
    super.key,
    required this.friend,
    required this.position,
    this.onTap,
    this.type = CardType.friends,
  });

  final FriendModel friend;
  final int position;
  final void Function()? onTap;
  final CardType type;

  @override
  Widget build(BuildContext context) {
    final username = context.read<UserViewModel>().getUser.username;
    return AppListTile(
      onTap: onTap,
      outerPadding:  EdgeInsets.only(
        left: AppThemeUtil.width(8.0),
        right: AppThemeUtil.width(18.0),
        top: AppThemeUtil.height(8.0),
        bottom: AppThemeUtil.height(8.0),
      ),
      decoration: BoxDecoration(
          color: (friend.username == username) ? kYellowColor20 : kWhiteColor5,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppThemeUtil.radius(200)),
            topRight: Radius.circular(AppThemeUtil.radius(100)),
            bottomLeft: Radius.circular(AppThemeUtil.radius(200)),
            bottomRight: Radius.circular(AppThemeUtil.radius(100)),
          ),
          border: Border.all(color: kWhiteColor.withOpacity(0.08),)
      ),
      leading: Container(
        decoration: BoxDecoration(
          color: kWhiteColor.withOpacity(0.12),
          borderRadius: friend.hasCountry ?
          BorderRadius.only(
            topLeft: Radius.circular(AppThemeUtil.radius(200)),
            bottomLeft: Radius.circular(AppThemeUtil.radius(200)),
            topRight: Radius.circular(AppThemeUtil.radius(200)),
            bottomRight: Radius.circular(AppThemeUtil.radius(100)),
          )
          :
          BorderRadius.circular(AppThemeUtil.radius(200)),
          border: Border.all(color: kWhiteColor.withOpacity(0.08))
        ),
        padding: EdgeInsets.only(
          top: AppThemeUtil.height(4),
          left: AppThemeUtil.width((type == CardType.groups && [1,2,3].contains(position))? 10 : 16),
          right: AppThemeUtil.width(4),
          bottom: AppThemeUtil.height(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Builder(
              builder: (context) {
                if(type == CardType.groups && [1,2,3].contains(position)) {
                  return  Stack(
                    alignment: Alignment.center,
                    children: [
                      ZSvgIcon(
                        position == 1? SvgAsset.medalYellow : position == 2 ? SvgAsset.medalSilver : SvgAsset.medalBrown,
                        size: AppThemeUtil.radius(32),
                      ),
                      Text('$position').semiBold().fontSize(12.6)
                          .color(position == 1 ? kWhiteColor : position == 2 ? const Color(0xFF654A88) : const Color(0xFF755042))
                          .position(bottom: AppThemeUtil.height(1)),
                    ],
                  );
                }
                return Text('$position').semiBold().fontSize(16.0).color(kWhiteColor);
              }
            ),
            const HSpace(width: 8.0),
            Stack(
              alignment: Alignment.centerRight,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: kWhiteColor.withOpacity(0.10))
                  ),
                  child: friend.hasProfilePhoto?
                  NetworkImageView(
                    imageUrl: friend.imagePath?? '',
                    shape: BoxShape.circle,
                    height: AppThemeUtil.radius(40),
                    width: AppThemeUtil.radius(40),
                    radius: 100,
                  )
                      :
                  CircleAvatar(
                    maxRadius: AppThemeUtil.radius(20),
                    backgroundColor: kWhiteColor15,
                    child: ZSvgIcon(
                      SvgAsset.user,
                      size: AppThemeUtil.radius(24.0),
                    ),
                  ),
                ),
                if(friend.hasCountry) CircleAvatar(
                  maxRadius: AppThemeUtil.radius(9),
                  backgroundColor: (friend.username == username) ? kYellowColor20 : kWhiteColor5,
                  child: NetworkImageView(
                    imageUrl: friend.getCountryImageUrl,
                    shape: BoxShape.circle,
                    height: AppThemeUtil.radius(16),
                    width: AppThemeUtil.radius(16),
                    radius: 200,
                  ),
                ).alignBottomRight()
              ],
            )
          ],
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            text: TextSpan(
              text: (friend.username == username)? 'You' : friend.username,
              style: kRegularFontStyle.copyWith(
                fontSize: AppThemeUtil.fontSize(14.0),
                color: kWhiteColor80,
              ),
            ),
          ),
          const VSpace(height: 8),
          RichText(
            text: TextSpan(
              text: friend.getCountryName,
              style: kRegularFontStyle.copyWith(
                fontSize: AppThemeUtil.fontSize(14.0),
                color: kWhiteColor50,
              ),
            ),
          ),
        ],
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
                text: '${friend.getDailyStep}'.toCurrencyFormat,
                style: kSemiBoldFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(16.0),
                  color: kWhiteColor,
                ),
            ),
            textAlign: TextAlign.end,
          ),
          const VSpace(height: 3),
          RichText(
            text: TextSpan(
                text: HelperUtil.timeAgo(DateTime.parse(friend.updatedAt)),
                style: kRegularFontStyle.copyWith(
                  fontSize: AppThemeUtil.fontSize(10.0),
                  color: kWhiteColor.withOpacity(0.5),
                ),
            ),
            textAlign: TextAlign.end,
          ),
        ],
      ),
    );
  }
}

enum CardType{
  friends,
  groups,
}
