import 'package:fitness/core/extensions/widgets/center_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/common.dart';
import '../../../../../../core/constants/text_style.dart';
import '../../../../../../core/routing/app_dialog.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/routing/app_navigator.dart';
import '../../../../../../core/routing/app_route.dart';
import '../../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../../shared_widgets/common/app_countdown.dart';
import '../../../../../shared_widgets/forms/otp_fields.dart';
import '../../../../../shared_widgets/modals/error_modal_content.dart';
import '../../view_models/user_view_model.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String otpCode;

  const OtpVerificationScreen({
    super.key,
    required this.otpCode,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  int initialSeconds = 60;
  int timerIncrement = 300;
  int endTime = 0;
  bool isResendBtnEnabled = false;
  String otpCode = '';


  Future<void> verifyOTP(String otp) async {
    if (otp == otpCode) {
      if(!mounted) return;
      final otpData = context.read<UserViewModel>().getOTPData;
      if(otpData['action'] == kResetPassAction){
        resetPassword();
        return;
      }

      if(otpData['action'] == kSignupAction){
        signup();
        return;
      }

    } else {
      AppDialog.popUpModal(
        context,
        modalContent: const ErrorModalContent(
          errorMessage: 'Otp code is incorrect',
        ),
      );
    }
  }



  void onEnd(){
    if(!mounted) return;
    setState(() => isResendBtnEnabled = true );
  }

  @override
  void initState() {
    endTime = DateTime.now().millisecondsSinceEpoch + 1000 * initialSeconds;
    otpCode = widget.otpCode?? '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final otpData = context.read<UserViewModel>().getOTPData;
    print(otpData);
    return AppScreenScaffold(
      title: otpData['action'] == 'sign-up'? "Sign Up": 'Forgot Password',
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VSpace(height: 212.0),
            const Text('Please check your email').fontSize(32).extraBold().color(kWhiteColor).letterSpacing(-1.1).height(48, 32).toCenter(),
            const VSpace(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text: 'We have sent a verification code to\n ',
                      style: kRegularFontStyle.copyWith(
                        fontSize: AppThemeUtil.fontSize(20.0),
                        color: kWhiteColor60,
                        letterSpacing: -1.1,
                      ),
                      children: [
                        TextSpan(
                          text: '${context.read<UserViewModel>().getOTPData['email'] ?? ''}',
                          style: kSemiBoldFontStyle.copyWith(
                            fontSize: AppThemeUtil.fontSize(20.0),
                            color: kWhiteColor,
                            letterSpacing: -1.1,
                          ),
                        ),
                      ]
                  ),
                ),
              ],
            ),

            const VSpace(height: 32.0),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OtpFields(
                  controller: TextEditingController(text: otpCode),
                  onCompleted: (code) async {
                    if (code.length == 4) {
                      await verifyOTP(code);
                    }
                  },
                ).paddingSymmetric(
                  horizontal: AppThemeUtil.width(61)
                ),
                const VSpace(height: 32.0),
                GestureDetector(
                  onTap: isResendBtnEnabled? () async{
                    final userProvider = context.read<UserViewModel>();
                    setState(() {
                      isResendBtnEnabled = false;
                      if (initialSeconds == 60) {
                        initialSeconds = timerIncrement;
                      } else {
                        initialSeconds += timerIncrement;
                      }
                    });
                    if(otpData['action'] == kResetPassAction){
                      await userProvider.forgotPassword(
                        context,
                        requestBody: {
                          "email": userProvider.getOTPData['email'],
                        },
                      );
                    }

                    if(!mounted) return;
                    setState(() {
                      endTime = DateTime.now().millisecondsSinceEpoch + 1000 * initialSeconds;
                      isResendBtnEnabled = false;
                      otpCode = userProvider.getResendOtpCode;
                    });

                  }: null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Didn\'t receive a code? ',
                      ).regular().fontSize(16).color(kWhiteColor).letterSpacing(-0.18).alignText(TextAlign.center),

                      AppCountDown(
                        endTime: endTime,
                        onEnd: onEnd,
                      ),

                    ],
                  ),
                ),
                const VSpace(height: 24.0),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: kWidthPadding),
      ),
    );
  }


  void signup(){
    AppNavigator.pushReplacementNamed(context, AppRoute.personalDetailSecondScreen);
  }

  void resetPassword(){
    AppNavigator.pushReplacementNamed(context, AppRoute.resetPasswordScreen);
  }

}