import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/constants/colors.dart';
import '../../../../../shared_widgets/base/app_screen_scaffold.dart';
import '../../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../../shared_widgets/forms/app_input_field.dart';
import '../../../../../shared_widgets/forms/field_eye.dart';
import '../../view_models/user_view_model.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final isHidden = ValueNotifier<bool>(true);
  final isHidden2 = ValueNotifier<bool>(true);
  final autoValidate =
      ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      hasLeading: false,
      appBar: false,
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
                      const Text('Password Reset')
                          .fontSize(32)
                          .extraBold()
                          .color(kWhiteColor)
                          .letterSpacing(-1.1)
                          .height(48, 32),
                      const VSpace(height: 8),
                      const Text('Enter your new password below')
                          .regular()
                          .fontSize(16)
                          .color(kWhiteColor60),
                      const VSpace(height: 24),
                      ValueListenableBuilder<bool>(
                          valueListenable: isHidden,
                          builder: (context, isHiddenValue, child) {
                            return AppInputField(
                              hintText: 'New Password',
                              obscureText: isHiddenValue,
                              suffixIcon: FieldEye(
                                onPressed: () {
                                  isHidden.value = !isHiddenValue;
                                },
                                isHidden: isHiddenValue,
                              ),
                              controller: passwordController,
                              validator: (value) {
                                if (value!.isEmpty) return 'Password is required';
                                if (value.length < 6) return 'Password does not match';
                                return null;
                              },
                            );
                          }),
                      const VSpace(height: 24),
                      ValueListenableBuilder<bool>(
                          valueListenable: isHidden2,
                          builder: (context, isHiddenValue, child) {
                            return AppInputField(
                              hintText: 'Repeat Password',
                              obscureText: isHiddenValue,
                              suffixIcon: FieldEye(
                                onPressed: () {
                                  isHidden2.value = !isHiddenValue;
                                },
                                isHidden: isHiddenValue,
                              ),
                              controller: newPasswordController,
                              validator: (value) {
                                if (value!.isEmpty) return 'Password is required';
                                if (value != passwordController.text) return 'Password does not match';
                                return null;
                              },
                            );
                          }),
                      const VSpace(height: 24),
                      AppPrimaryButton(
                        text: 'Reset Password',
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            final userProvider = context.read<UserViewModel>();
                            await userProvider.resetPassword(
                              context,
                              requestBody: {
                                "email": context.read<UserViewModel>().getOTPData['email'],
                                "password": newPasswordController.text,
                              },
                            );
                          } else {
                            autoValidate.value =
                                AutovalidateMode.onUserInteraction;
                          }
                        },
                        minWidth: double.infinity,
                      ),
                    ],
                  ).paddingSymmetric(horizontal: kWidthPadding),
                );
              })),
    );
  }
}
