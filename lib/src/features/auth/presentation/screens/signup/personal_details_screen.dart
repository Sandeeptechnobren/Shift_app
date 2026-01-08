import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/constants/text_style.dart';
import 'package:fitness/core/extensions/email_validator_extension.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/auth/domain/models/country/country_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/forms/app_input_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/age_range/age_range_model.dart';
import '../../../domain/models/gender/gender_model.dart';
import '../../view_models/user_view_model.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> {
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  GenderModel selectedGender = GenderModel.initial();
  AgeRangeModel selectedAgeRange = AgeRangeModel.initial();
  CountryModel selectedCountry = CountryModel.initial();
  final isHidden = ValueNotifier<bool>(true);
  final autoValidate =
      ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().setUsernameAvailable('', true);
    });
    super.initState();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      appBarBackgroundColor: Colors.transparent,
      title: 'Your Details',
      hasBottomBorder: false,
      bottomNavigationBar: AppBottomNavWrapper(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppPrimaryButton(
              text: 'Next',
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final userProvider = context.read<UserViewModel>();

                  userProvider.setSignupRequestBody({
                    "firstname": firstNameController.text,
                    "lastname": lastNameController.text,
                    "email": emailController.text,
                  });
                  userProvider.setOTPData({
                    'action': kSignupAction,
                    "email": emailController.text,
                  });

                  await userProvider.signUpOTP(
                    context,
                    requestBody: {
                      "email": emailController.text,
                    },
                  );
                } else {
                  autoValidate.value = AutovalidateMode.onUserInteraction;
                }
              },
              minWidth: double.infinity,
            ),
            const VSpace(height: 16.0),
            AppTextButton(
              onPressed: () {
                AppNavigator.pushNamed(context, AppRoute.login);
              },
              child: RichText(
                text: TextSpan(
                    text: 'Already have an account? ',
                    style: kRegularFontStyle.copyWith(
                      fontSize: AppThemeUtil.fontSize(16.0),
                      color: kWhiteColor,
                    ),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: kBoldFontStyle.copyWith(
                          fontSize: AppThemeUtil.fontSize(16.0),
                          color: kGreenColor,
                        ),
                      ),
                    ]),
              ),
            )
          ],
        ),
      ),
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
                    const Text('Let\'s make walking sexy')
                        .fontSize(32)
                        .extraBold()
                        .color(kWhiteColor)
                        .letterSpacing(-1.1)
                        .height(48, 32),
                    const VSpace(height: 24),
                    Row(
                      children: [
                        AppInputField(
                          controller: firstNameController,
                          hintText: 'First Name',
                          validator: (value) {
                            if (value!.isEmpty)
                              return 'First Name field must not be empty';
                            return null;
                          },
                        ).expanded(),
                        const HSpace(width: 12),
                        AppInputField(
                          controller: lastNameController,
                          hintText: 'Last Name',
                          validator: (value) {
                            if (value!.isEmpty)
                              return 'Last Name field must not be empty';
                            return null;
                          },
                        ).expanded(),
                      ],
                    ),
                    const VSpace(height: 12.0),
                    AppInputField(
                      controller: emailController,
                      hintText: 'Email',
                      validator: (value) {
                        if (value!.isEmpty)
                          return 'Email field must not be empty';
                        if (!value.isValidEmail())
                          return 'Email entered is invalid';
                        return null;
                      },
                    ),
                  ],
                ),
              );
            }),
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }

  Future<void> verifyUsername(String username) async {
    if (!mounted) return;
    await context.read<UserViewModel>().verifyUsername(
          context,
          username: username,
        );
  }
}
