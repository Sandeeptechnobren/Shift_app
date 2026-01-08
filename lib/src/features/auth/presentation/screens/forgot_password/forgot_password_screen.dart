
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/email_validator_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/utils/app_theme_util.dart';
import '../../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../../shared_widgets/forms/app_input_field.dart';
import '../../view_models/user_view_model.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final autoValidate = ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);
  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: "Forgot Password",
      bottomNavigationBar: AppBottomNavWrapper(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Remember credentials now? ").regular().fontSize(16).color(kWhiteColor),
            const Text("Login").bold().fontSize(16).color(AppThemeUtil.getThemeColor(kGreenColor)).onPressed((){
              AppNavigator.pop(context);
            })
          ],
        ),
      ),
      child: SingleChildScrollView(
        child: ValueListenableBuilder<AutovalidateMode>(
        valueListenable: autoValidate,
        builder: (context, autoValidateValue, child) {
          return Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VSpace(height: 64),
                const Text('Forgot Password').fontSize(32).extraBold().color(kWhiteColor).letterSpacing(-1.1).height(48, 32),
                const VSpace(height: 8),
                const Text('Enter your email below to complete password reset').regular().fontSize(16).color(kWhiteColor),
                const VSpace(height: 24),
                AppInputField(
                  controller: emailController,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value){
                    if(value!.isEmpty) return 'Email field must not be empty';
                    if(!value.isValidEmail()) return 'Email entered is invalid';
                    return null;
                  },
                ),
                const VSpace(height: 24),
                AppPrimaryButton(
                  text: 'Reset Password',
                  onPressed: ()async{
                    if(formKey.currentState!.validate()){
                      final userProvider = context.read<UserViewModel>();
                      userProvider.setOTPData({
                        'action': kResetPassAction,
                        "email": emailController.text,
                      });

                      userProvider.forgotPassword(
                        context,
                        requestBody: {
                          "email": emailController.text,
                        },
                      );
                    }else{
                      autoValidate.value = AutovalidateMode.onUserInteraction;
                    }
                  },
                  minWidth: double.infinity,
                ),

              ],
            ).paddingSymmetric(
              horizontal: kWidthPadding
            ),
          );
        })
      ),
    );
  }
}
