import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/constants/text_style.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/routing/app_route.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/utils/helper_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/domain/models/country/country_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/buttons/app_text_button.dart';
import 'package:fitness/src/shared_widgets/common/app_bottom_nav_wrapper.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/forms/app_input_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../shared_widgets/common/zloading.dart';
import '../../../../../shared_widgets/forms/field_eye.dart';
import '../../../domain/models/age_range/age_range_model.dart';
import '../../../domain/models/gender/gender_model.dart';
import '../../view_models/user_view_model.dart';
import '../../widgets/age_range_modal_content.dart';
import '../../widgets/country_modal_content.dart';
import '../../widgets/gender_modal_content.dart';


class PersonalDetailsSecondScreen extends StatefulWidget {
  const PersonalDetailsSecondScreen({super.key});

  @override
  State<PersonalDetailsSecondScreen> createState() => _PersonalDetailsSecondScreenState();
}

class _PersonalDetailsSecondScreenState extends State<PersonalDetailsSecondScreen> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final countryController = TextEditingController();
  final passwordController = TextEditingController();
  final genderController = TextEditingController();
  final ageController = TextEditingController();
  GenderModel selectedGender = GenderModel.initial();
  AgeRangeModel selectedAgeRange = AgeRangeModel.initial();
  CountryModel selectedCountry = CountryModel.initial();
  final isHidden = ValueNotifier<bool>(true);
  final autoValidate = ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);


  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().setUsernameAvailable('', true);
    });
    super.initState();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    genderController.dispose();
    ageController.dispose();
    countryController.dispose();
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
              text: 'Sign Up',
              onPressed: () async{
                final authProvider = context.read<UserViewModel>();
                if(formKey.currentState!.validate()){
                  await context.read<UserViewModel>().authentication(
                    context,
                    type: 'signup',
                    requestBody: {
                      ...authProvider.getSignupRequestBody,
                      "password": passwordController.text,
                      "username": usernameController.text,
                      "gender": selectedGender.id,
                      "ageGroup": selectedAgeRange.id,
                      "country": selectedCountry.id,
                      'os': HelperUtil.getOSPlatform,
                    },
                  );
                }else{
                  autoValidate.value = AutovalidateMode.onUserInteraction;
                }
              },
              minWidth: double.infinity,
            ),
            const VSpace(height: 16.0),
            AppTextButton(
              onPressed: (){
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
                    ]
                ),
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
                    const Text('Let\'s make walking sexy').fontSize(32).extraBold().color(kWhiteColor).letterSpacing(-1.1).height(48, 32),
                    const VSpace(height: 24),
                    BaseView<UserViewModel>(
                        builder: (context, userConsumer, child) {
                          return FocusScope(
                            child: Focus(
                              onFocusChange: (focus) async{
                                if(!focus && usernameController.text.isNotEmpty){
                                  if(userConsumer.getComponentLoading('verifyUsername')) return;
                                  await verifyUsername(usernameController.text);
                                }
                              },
                              child: AppInputField(
                                controller: usernameController,
                                hintText: 'Username',
                                validator: (value){
                                  if(value!.isEmpty) return 'Username field must not be empty';
                                  return null;
                                },
                                onChanged: (value){
                                  if(value!.isEmpty){
                                    context.read<UserViewModel>().setUsernameAvailable('', true);
                                  }
                                },
                                suffixIcon: userConsumer.getComponentLoading('verifyUsername')?
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const ZLoading(size: 20,).paddingOnly(right: 16.0),
                                  ],
                                ) : userConsumer.getUsernameAvailableStatus == kAvailable?
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: kGreenColor,
                                      size: AppThemeUtil.radius(24.0),
                                    ).paddingOnly(right: 16.0),
                                  ],
                                ) : null,
                                customBorderColor: (userConsumer.getUsernameAvailableStatus.isNotEmpty && userConsumer.getUsernameAvailableStatus != kAvailable)? kError600:null,
                                helperText: (userConsumer.getUsernameAvailableStatus.isNotEmpty && userConsumer.getUsernameAvailableStatus != kAvailable)? userConsumer.getUsernameAvailableStatus : ' ',
                                helperStyleColor: (userConsumer.getUsernameAvailableStatus.isNotEmpty && userConsumer.getUsernameAvailableStatus != kAvailable)? kError600 : null,
                              ),
                            ),
                          );
                        }
                    ),
                    const VSpace(height: 16.0),
                    AppInputField(
                      controller: countryController,
                      hintText: 'Country',
                      readOnly: true,
                      validator: (value){
                        if(value!.isEmpty) return 'Country field must not be empty';
                        return null;
                      },
                      suffixIcon: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        maxRadius: AppThemeUtil.radius(10.5),
                        child: ZSvgIcon(
                          SvgAsset.altArrowDown,
                          color: kWhiteColor,
                          size: AppThemeUtil.radius(21),
                        ),
                      ),
                      onTap: () async{
                        final result = await AppDialog.popUpModal(
                          context,
                          modalContent: const CountryModalContent(),
                        );

                        if(result != null){
                          countryController.text = (result as CountryModel).name;
                          selectedCountry = result;
                        }
                      },
                    ),
                    const VSpace(height: 16.0),
                    AppInputField(
                      controller: genderController,
                      hintText: 'Gender',
                      readOnly: true,
                      validator: (value){
                        if(value!.isEmpty) return 'Gender field must not be empty';
                        return null;
                      },
                      suffixIcon: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        maxRadius: AppThemeUtil.radius(10.5),
                        child: ZSvgIcon(
                          SvgAsset.altArrowDown,
                          color: kWhiteColor,
                          size: AppThemeUtil.radius(21),
                        ),
                      ),
                      onTap: () async{
                        final result = await AppDialog.popUpModal(
                          context,
                          modalContent: GenderModalContent(selectedGender: selectedGender),
                        );

                        if(result != null){
                          genderController.text = (result as GenderModel).gender;
                          selectedGender = result;
                        }
                      },
                    ),
                    const VSpace(height: 16.0),
                    AppInputField(
                      controller: ageController,
                      hintText: 'Age Range',
                      readOnly: true,
                      validator: (value){
                        if(value!.isEmpty) return 'Age range field must not be empty';
                        return null;
                      },
                      suffixIcon: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        maxRadius: AppThemeUtil.radius(10.5),
                        child: ZSvgIcon(
                          SvgAsset.altArrowDown,
                          color: kWhiteColor,
                          size: AppThemeUtil.radius(21),
                        ),
                      ),
                      onTap: () async{
                        final result = await AppDialog.popUpModal(
                          context,
                          modalContent: AgeRangeModalContent(
                            selectedRange: selectedAgeRange,
                          ),
                        );

                        if(result != null){
                          ageController.text = (result as AgeRangeModel).group;
                          selectedAgeRange = result;
                        }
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
                  ],
                ),
              );
            }
        ),
      ).paddingSymmetric(horizontal: kWidthPadding),
    );
  }

  Future<void> verifyUsername(String username) async{
    if(!mounted) return;
    await context.read<UserViewModel>().verifyUsername(
      context,
      username: username,
    );
  }
}
