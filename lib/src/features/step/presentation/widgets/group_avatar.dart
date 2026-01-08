import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/app_theme_util.dart';

class GroupAvatar extends StatelessWidget {
  const GroupAvatar({
    super.key,
    this.itemCount = 1,
    this.insideRadius,
    this.outSideRadius,
    this.backgroundImage,
    this.widthFactor,
    this.backgroundColor,
    this.counterText = '+1',
  });

  final Color? backgroundColor;
  final int itemCount;
  final double? insideRadius;
  final double? outSideRadius;
  final ImageProvider<Object>? backgroundImage;
  final double? widthFactor;
  final String counterText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppThemeUtil.radius(32),
      padding: EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(12),
      ),
      margin: EdgeInsets.only(right: AppThemeUtil.width(4)),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: kWhiteColor, borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))),
      child: Center(child: Text(counterText).bold().fontSize(10).color(kPrimaryBlack)),
    );
    // int count = itemCount >= 4 ? 4 : itemCount;
    // if (itemCount == 0) return const SizedBox.shrink();
    // return Container(
    //   alignment: Alignment.center,
    //   padding: EdgeInsets.symmetric(
    //     horizontal: AppThemeUtil.width(12),
    //     vertical: AppThemeUtil.height(4),
    //   ),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(AppThemeUtil.radius(100)),
    //     color: kWhiteColor12,
    //     border: Border.all(color: kWhiteColor.withOpacity(0.08)),
    //   ),
    //   child: Row(
    //     mainAxisSize: MainAxisSize.min,
    //     children: List.generate(count, (index) {
    //       return Builder(builder: (context) {
    //         return Align(
    //           widthFactor: widthFactor ?? 0.6,
    //           child: (count <= 3 ? false : index == count - 1)
    //               ? Container(
    //                   height: AppThemeUtil.radius(32),
    //                   padding: EdgeInsets.symmetric(
    //                     horizontal: AppThemeUtil.width(8),
    //                   ),
    //                   margin: EdgeInsets.only(right: AppThemeUtil.width(4)),
    //                   alignment: Alignment.center,
    //                   decoration: BoxDecoration(color: kWhiteColor, borderRadius: BorderRadius.circular(AppThemeUtil.radius(100))),
    //                   child: Text(counterText).bold().fontSize(10).color(kPrimaryBlack),
    //                 )
    //               : index >= 3
    //                   ? const SizedBox.shrink()
    //                   : CircleAvatar(
    //                       maxRadius: outSideRadius ?? 16,
    //                       backgroundColor: backgroundColor ?? kWhiteColor.withOpacity(0.08),
    //                       child: CircleAvatar(
    //                         maxRadius: insideRadius ?? 15,
    //                         backgroundImage: backgroundImage,
    //                       ),
    //                     ),
    //         );
    //       });
    //     }),
    //   ),
    // );
  }
}
