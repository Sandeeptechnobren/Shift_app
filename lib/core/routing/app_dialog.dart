import 'dart:async';
import 'dart:ui';
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:flash/flash_helper.dart';
import 'package:flutter/material.dart';
import '../../src/shared_widgets/common/h_space.dart';
import '../constants/colors.dart';
import '../utils/app_theme_util.dart';
import '../utils/helper_util.dart';

enum DialogAction { yes, abort }

class AppDialog {

  static Future<void> loadingDialog(BuildContext context,{String? text}) async {
    return showDialog<void>(
        context: context,
        barrierDismissible: false,
        barrierColor: const Color(0xB2070F15),
        builder: (BuildContext context) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
            child: PopScope(
              canPop: false,
              child: SimpleDialog(
                elevation: 0.0,
                contentPadding: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                titlePadding: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                backgroundColor: Colors.transparent,
                children: <Widget>[
                  Center(
                    child: Image.asset(
                      AnimationAsset.walking,
                      width: AppThemeUtil.radius(130),
                      height: AppThemeUtil.radius(130),
                    ),
                  ),
              if (text != null && text.isNotEmpty) ...[
                Text(text).extraBold()
                    .fontSize(18.0)
                    .color(kWhiteColor.withOpacity(0.6))
                    .alignText(TextAlign.center)
                ]

                ],
              ),
            ),
          );
        },
    );
  }


  static Future showScrollableBottomSheet( {
    required BuildContext context,
    bool? isDismissible,
    bool useSafeArea = true,
    required Widget Function(BuildContext) builder
  })
  {
    return showModalBottomSheet(
      context: context,
      elevation: 0,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: false,
      useSafeArea: HelperUtil.isIOS? false : useSafeArea,
      isDismissible: isDismissible?? true,
      barrierColor: const Color(0xB2070F15),
      builder: builder,
    );
  }

  static Future<dynamic> popUpModal(BuildContext context,{
    bool willPop = true,
    bool barrierDismissible = false,
    required Widget modalContent,
  }) async {
    return showDialog(
      barrierDismissible: barrierDismissible,
      barrierColor: const Color(0xB2070F15),
      context: context,
      builder: (BuildContext context) {
        return  PopScope(
          canPop: willPop,
          child: modalContent,
        );
      },
    );
  }


  static Future<void> showSuccessAlert(BuildContext context, String message, {Alignment? alignment, MainAxisSize mainAxisSize = MainAxisSize.max}) async {
    context.showToast(
      Row(
        mainAxisSize: mainAxisSize,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(message).bold().fontSize(16.0).color(kBlackColor).flexible(),
          const HSpace(width: 8.0),
          CircleAvatar(
            maxRadius: AppThemeUtil.radius(20.0),
            backgroundColor: kBlackColor,
            child: Icon(
              Icons.check,
              size: AppThemeUtil.radius(20.0),
              color: kGreenColor,
            ),
          ),
        ],
      ),
      backgroundColor: const Color(0xFF58CE88),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(50.0)),
      ),
      elevation: 0,
      queue: false,
      alignment: alignment ?? Alignment(0.0, HelperUtil.isIOS? -0.70: -0.75),
      padding: EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(12.0),
        vertical: AppThemeUtil.height(12.0),
      ),
    );
  }

  static Future<void> showWarningAlert(BuildContext context, String message, {MainAxisSize mainAxisSize = MainAxisSize.max}) async {
    context.showToast(
        Row(
          mainAxisSize: mainAxisSize,
          children: [
            CircleAvatar(
              maxRadius: AppThemeUtil.radius(10.0),
              backgroundColor: kYellowColor,
              child: Icon(
                Icons.close,
                size: AppThemeUtil.radius(10.0),
                color: kWhiteColor,
              ),
            ),
            const HSpace(width: 8.0),
            Text(message).bold().fontSize(14.0).color(kWhiteColor).flexible(),
          ],
        ),
        backgroundColor: kYellowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemeUtil.radius(100.0)),
        ),
        elevation: 0,
        queue: false,
        alignment: Alignment(0.0, HelperUtil.isIOS? -0.70: -0.75),
        padding: EdgeInsets.symmetric(
          horizontal: AppThemeUtil.width(12.0),
          vertical: AppThemeUtil.height(12.0),
        ),
    );
  }

  static Future<void> showErrorAlert(BuildContext context, String message, {MainAxisSize mainAxisSize = MainAxisSize.max}) async {
    context.showToast(
      Row(
        mainAxisSize: mainAxisSize,
        children: [
          CircleAvatar(
            maxRadius: AppThemeUtil.radius(10.0),
            backgroundColor: kGreenColor10,
            child: Icon(
              Icons.info_rounded,
              size: AppThemeUtil.radius(12.0),
              color: kWhiteColor,
            ),
          ),
          const HSpace(width: 8.0),
          Text(message).bold().fontSize(14.0).color(kWhiteColor).flexible(),
        ],
      ),
      backgroundColor: kDisabledColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12.0)),
      ),
      elevation: 0,
      queue: false,
      alignment: Alignment(0.0, HelperUtil.isIOS? -0.70: -0.75),
      padding: EdgeInsets.symmetric(
        horizontal: AppThemeUtil.width(12.0),
        vertical: AppThemeUtil.height(12.0),
      ),
      duration: const Duration(seconds: 4),
    );
  }


}
