import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/email_validator_extension.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/forms/app_input_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/env/environment.dart';
import '../../../../../shared_widgets/forms/field_eye.dart';
import '../../view_models/user_view_model.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isHidden = ValueNotifier<bool>(true);
  final autoValidate = ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBarBackgroundColor: Colors.transparent,
      title: 'Sign In',
      child: SingleChildScrollView(
        child: ValueListenableBuilder<AutovalidateMode>(
          valueListenable: autoValidate,
          builder: (context, autoValidateValue, child) {
            return Form(
              key: formKey,
              autovalidateMode: autoValidateValue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VSpace(height: 48),
                  const Text('Welcome').fontSize(32).extraBold().color(kWhiteColor).letterSpacing(-1.1).height(48, 32),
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
                  const VSpace(height: 16.0),
                  ValueListenableBuilder<bool>(
                      valueListenable: isHidden,
                      builder: (context, isHiddenValue, child) {
                        return AppInputField(
                          hintText: 'Password',
                          obscureText: isHiddenValue,
                          suffixIcon: FieldEye(
                            onPressed: (){
                              isHidden.value = !isHiddenValue;
                            },
                            isHidden: isHiddenValue,
                          ),
                          controller: passwordController,
                          validator: (value) {
                            if (value!.isEmpty) return 'Password is required';
                            if (value.length < 6) return 'Password must be at least 6 characters';
                            return null;
                          },
                        );
                      }
                  ),
                  const VSpace(height: 20.0),
                  const Text('Forgot Password').regular().fontSize(16).color(kWhiteColor)
                      .paddingOnly(top: 4, bottom: 4).onPressed((){
                    AppNavigator.pushNamed(context, AppRoute.forgotPasswordScreen);
                  }).alignCenterRight(),
                  const VSpace(height: 20.0),
                  AppPrimaryButton(
                    text: 'Login',
                    onPressed: () async{
                      if(formKey.currentState!.validate()){
                        await context.read<UserViewModel>().authentication(
                          context,
                          requestBody: {
                            "password": passwordController.text,
                            "email": emailController.text,
                            'os': HelperUtil.getOSPlatform,
                          },
                        );
                      }else{
                        autoValidate.value = AutovalidateMode.onUserInteraction;
                      }
                    },
                    minWidth: double.infinity,
                  ),
                ],
              ),
            );
          }
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }

  Future<void> verifyUsername(String username) async{
    await context.read<UserViewModel>().verifyUsername(
      context,
      username: username,
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController.text = "abjushsaxena90@gmail.com";
    passwordController.text = "756624@Ad";
  }
}
