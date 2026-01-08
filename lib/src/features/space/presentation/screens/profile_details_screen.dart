
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/constants/common.dart';
import 'package:fitness/core/extensions/email_validator_extension.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/expanded_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/base/app_screen_scaffold.dart';
import 'package:fitness/src/shared_widgets/buttons/app_icon_text_button.dart';
import 'package:fitness/src/shared_widgets/common/h_space.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_dialog.dart';
import '../../../../../core/utils/media_file_util.dart';
import '../../../../../core/utils/permission_util.dart';
import '../../../../shared_widgets/buttons/app_primary_button.dart';
import '../../../../shared_widgets/common/network_image_view.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../../../../shared_widgets/forms/app_input_field.dart';
import '../../../auth/domain/models/age_range/age_range_model.dart';
import '../../../auth/domain/models/country/country_model.dart';
import '../../../auth/domain/models/gender/gender_model.dart';
import '../../../auth/presentation/widgets/age_range_modal_content.dart';
import '../../../auth/presentation/widgets/country_modal_content.dart';
import '../../../auth/presentation/widgets/gender_modal_content.dart';


class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key});

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final genderController = TextEditingController();
  final ageController = TextEditingController();
  final countryController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  GenderModel selectedGender = GenderModel.initial();
  AgeRangeModel selectedAgeRange = AgeRangeModel.initial();
  CountryModel? selectedCountry;
  final autoValidate = ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);
  final enabledSave = ValueNotifier<bool>(false);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = context.read<UserViewModel>();
      userProvider.setUsernameAvailable('', true);
      final user = userProvider.getUser;
      usernameController.text = user.username;
      emailController.text = user.email;
      genderController.text = user.gender.gender;
      ageController.text = user.ageGroup.group;
      countryController.text = user.getCountryName;
      selectedGender = user.gender;
      selectedAgeRange = user.ageGroup;
      selectedAgeRange = user.ageGroup;
      selectedCountry = user.country;
      firstNameController.text = user.firstname ?? '';
      lastNameController.text = user.lastname ?? '';
    });
    super.initState();
  }


  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    genderController.dispose();
    ageController.dispose();
    countryController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenScaffold(
      title: 'Profile Details',
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const VSpace(height: 20),
            BaseView<UserViewModel>(
              builder: (context, userConsumer, child){
                if(userConsumer.getUser.hasProfilePhoto){
                  return NetworkImageView(
                    imageUrl: userConsumer.getUser.imagePath?? '',
                    width: AppThemeUtil.radius(120),
                    height: AppThemeUtil.radius(120),
                    radius: 100.0,
                    shape: BoxShape.circle,
                  );
                }
                return CircleAvatar(
                  maxRadius: AppThemeUtil.radius(60),
                  backgroundColor: kWhiteColor.withOpacity(0.1),
                  child: CircleAvatar(
                    maxRadius: AppThemeUtil.radius(58),
                    backgroundColor: const Color(0xFF445563),
                    child: ZSvgIcon(
                      SvgAsset.user,
                      size: AppThemeUtil.radius(36.0),
                    ),
                  ),
                );
              },
            ).alignCenter(),
            const VSpace(height: 16),
            AppIconTextButton(
              onPressed: () async{
                if(await PermissionUtil.getStoragePermission()){
                  String? croppedFile = await MediaFileUtil.getPickedImage();
                  if(croppedFile != null){
                    if(!context.mounted) return;
                    await context.read<UserViewModel>().updateProfilePhoto(
                      context,
                      requestBody: {
                        "profilePhoto": croppedFile,
                      },
                    );
                  }
                }
              },
              height: 42,
              text: 'Upload image',
              icon: ZSvgIcon(
                SvgAsset.galleryOutline,
                size: AppThemeUtil.radius(18),
                color: kGreenColor,
              ),
              color: Colors.transparent,
              borderColor: kGreenColor.withOpacity(0.4),
              textColor: kGreenColor,
              fontSize: 14,
              minWidth: 153,
              mainAxisSize: MainAxisSize.min,
            ),

            const VSpace(height: 32),
            ValueListenableBuilder<AutovalidateMode>(
                valueListenable: autoValidate,
                builder: (context, autoValidateValue, child) {
                  return Form(
                    key: formKey,
                    autovalidateMode: autoValidateValue,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            AppInputField(
                              controller: firstNameController,
                              hintText: 'First Name',
                              keyboardType: TextInputType.text,
                              validator: (value){
                                if(value!.isEmpty) return 'First Name field must not be empty';
                                return null;
                              },
                              onChanged: (value){
                                enabledSave.value = _hasFieldsChanged;
                              },
                            ).expanded(),
                            const HSpace(width: 10),
                            AppInputField(
                              controller: lastNameController,
                              hintText: 'Last Name',
                              keyboardType: TextInputType.text,
                              validator: (value){
                                if(value!.isEmpty) return 'Last Name field must not be empty';
                                return null;
                              },
                              onChanged: (value){
                                enabledSave.value = _hasFieldsChanged;
                              },
                            ).expanded(),
                          ],
                        ),
                        BaseView<UserViewModel>(
                          builder: (context, userConsumer, child) {
                            return FocusScope(
                              child: Focus(
                                onFocusChange: (focus) async{
                                  if(!focus && usernameController.text.isNotEmpty){
                                    if(userConsumer.getComponentLoading('verifyUsername')) return;
                                    if((userConsumer.getUser.username).toLowerCase() == usernameController.text.trim().toLowerCase()){
                                      context.read<UserViewModel>().setUsernameAvailable('', true);
                                      return;
                                    }
                                    await verifyUsername(usernameController.text);
                                  }
                                },
                                child: AppInputField(
                                  controller: usernameController,
                                  hintText: 'Username',
                                  validator: (value){
                                    if(value!.isEmpty) return 'Username field must not be empty';
                                    if(userConsumer.getUsernameAvailableStatus.isNotEmpty && userConsumer.getUsernameAvailableStatus != kAvailable) return 'Username exists';
                                    return null;
                                  },
                                  onChanged: (value){
                                    if(value!.isEmpty){
                                      context.read<UserViewModel>().setUsernameAvailable('', true);
                                    }
                                    enabledSave.value = _hasFieldsChanged;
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
                                  helperHeight: (userConsumer.getUsernameAvailableStatus.isNotEmpty && userConsumer.getUsernameAvailableStatus != kAvailable)? 1: 0.1,
                                ),
                              ),
                            );
                          }
                        ),
                        const VSpace(height: 10),
                        AppInputField(
                          controller: emailController,
                          hintText: 'Email',
                          keyboardType: TextInputType.emailAddress,
                          validator: (value){
                            if(value!.isEmpty) return 'Email field must not be empty';
                            if(!value.isValidEmail()) return 'Email entered is invalid';
                            return null;
                          },
                          onChanged: (value){
                            enabledSave.value = _hasFieldsChanged;
                          },
                        ),
                        const VSpace(height: 10.0),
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
                              enabledSave.value = _hasFieldsChanged;
                            }
                          },
                        ),
                        const VSpace(height: 10.0),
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
                              enabledSave.value = _hasFieldsChanged;
                            }
                          },
                        ),
                        const VSpace(height: 10.0),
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
                              enabledSave.value = _hasFieldsChanged;
                            }
                          },
                        ),
                        const VSpace(height: 16.0),

                        ValueListenableBuilder<bool>(
                          valueListenable: enabledSave,
                          builder: (context, enabledSaveValue, child) {
                            return AppPrimaryButton(
                              text: 'Save Changes',
                              onPressed: enabledSaveValue ?  () async{
                                if(formKey.currentState!.validate()){
                                  await context.read<UserViewModel>().updateUser(
                                    context,
                                    requestBody: {
                                      "firstname": firstNameController.text,
                                      "lastname": lastNameController.text,
                                      "email": emailController.text,
                                      "username": usernameController.text,
                                      "gender": selectedGender.id,
                                      "ageGroup": selectedAgeRange.id,
                                      "country": selectedCountry?.id,
                                    },
                                  );
                                }else{
                                  autoValidate.value = AutovalidateMode.onUserInteraction;
                                }
                              } : null,
                              minWidth: double.infinity,
                            );
                          }
                        ),
                      ],
                    ),
                  );
                }
            ),
          ],
        ).paddingSymmetric(horizontal: kWidthPadding),
      ),
    );
  }


  Future<void> verifyUsername(String username) async{
    if(!mounted) return;
    await context.read<UserViewModel>().verifyUsername(
      context,
      username: username,
    );
  }

  bool get _hasFieldsChanged{
    final user = context.read<UserViewModel>().getUser;
    final hasUsernameChanged = (user.username).toLowerCase() != usernameController.text.trim().toLowerCase();
    final hasEmailChanged = (user.email).toLowerCase() != emailController.text.trim().toLowerCase();
    final hasGenderChanged = (user.gender.gender).toLowerCase() != genderController.text.trim().toLowerCase();
    final hasAgeGroupChanged = (user.ageGroup.group).toLowerCase() != ageController.text.trim().toLowerCase();
    final hasCountryChanged = user.getCountryName.toLowerCase() != countryController.text.trim().toLowerCase();
    final hasFirstNameChanged = user.firstname?.toLowerCase() != firstNameController.text.trim().toLowerCase();
    final hasLastNameChanged = user.lastname?.toLowerCase() != lastNameController.text.trim().toLowerCase();
    return (hasUsernameChanged || hasEmailChanged || hasGenderChanged || hasAgeGroupChanged || hasCountryChanged || hasFirstNameChanged || hasLastNameChanged);
  }

}
