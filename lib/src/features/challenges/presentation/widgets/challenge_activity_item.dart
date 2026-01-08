import 'package:fitness/core/extensions/string_extension.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/v_space.dart';
import '../../domain/sessions/session_model.dart';

class ChallengeActivityItem extends StatelessWidget {
  const ChallengeActivityItem({
    super.key,
    required this.session,
    this.index = 1,
  });

  final SessionModel session;
  final int index;

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppThemeUtil.width(12),
          ),
          decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: kGreenColor, width: 2))
          ),
          child: Text('Day $index').regular().fontSize(14).color(kWhiteColor80),
        ),
        const VSpace(height: 16),
        Container(
          padding: EdgeInsets.all(AppThemeUtil.radius(16)),
          decoration: BoxDecoration(
            color: kWhiteColor5,
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
            border: Border.all(color: kWhiteColor.withOpacity(0.08)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        maxRadius: AppThemeUtil.radius(16),
                        backgroundColor: kWhiteColor12,
                        child: ZSvgIcon(
                          SvgAsset.running,
                          size: AppThemeUtil.radius(16),
                          color: kYellowColor,
                        ),
                      ),
                      const HSpace(width: 12),
                      Text(session.steps.toString().toCurrencyFormat).extraBold().fontSize(20).color(kWhiteColor),
                    ],
                  ).flexible(),
                  // Container(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: AppThemeUtil.width(8),
                  //     vertical: AppThemeUtil.height(4),
                  //   ),
                  //   decoration: BoxDecoration(
                  //     color: const Color(0xFF475967),
                  //     borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
                  //   ),
                  //   child: RichText(
                  //     text: TextSpan(
                  //       text: '${session.formattedTimeSpent} walk',
                  //       style: kRegularFontStyle.copyWith(
                  //         fontSize: AppThemeUtil.fontSize(12.0),
                  //         color: kWhiteColor,
                  //       ),
                  //     ),
                  //     textAlign: TextAlign.end,
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
