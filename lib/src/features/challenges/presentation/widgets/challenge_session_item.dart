import 'package:fitness/core/extensions/date_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../domain/sessions/session_model.dart';

class ChallengeSessionItem extends StatelessWidget {
  const ChallengeSessionItem({
    super.key,
    required this.session,
  });

  final SessionModel session;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppThemeUtil.radius(12)),
      decoration: BoxDecoration(
        color: kBlackColor30,
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ZSvgIcon(
                SvgAsset.clock,
                size: AppThemeUtil.radius(16),
                color: kWhiteColor,
              ),
              const HSpace(width: 8),
              const Text('Session').extraBold().fontSize(16).color(kWhiteColor),
            ],
          ),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         const Text('Start Time').regular().fontSize(12).color(kWhiteColor70),
          //         Text(DateTime.parse(session.startDateAndTime).format('h:mm a')).bold().fontSize(16).color(kWhiteColor),
          //       ],
          //     ),
          //     const HSpace(width: 24),
          //     Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         const Text('End Time').regular().fontSize(12).color(kWhiteColor70),
          //         Text(DateTime.parse(session.endDateAndTime).format('h:mm a')).bold().fontSize(16).color(kWhiteColor),
          //       ],
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
