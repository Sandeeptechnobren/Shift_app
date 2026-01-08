import 'dart:io';

import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_dialog.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/src/features/step/presentation/view_models/group_view_model.dart';
import 'package:fitness/src/shared_widgets/buttons/app_primary_button.dart';
import 'package:fitness/src/shared_widgets/buttons/app_switch_button.dart';
import 'package:fitness/src/shared_widgets/common/v_space.dart';
import 'package:fitness/src/shared_widgets/forms/app_input_field.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions_item.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/assets.dart';
import '../../../../../core/utils/media_file_util.dart';
import '../../../../../core/utils/permission_util.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/app_keyboard_action.dart';
import '../../../../shared_widgets/common/dashed_border.dart';
import '../../../../shared_widgets/common/h_space.dart';
import '../../../../shared_widgets/common/svg_icon.dart';

class CreateGroupModalContent extends StatefulWidget {
  const CreateGroupModalContent({
    super.key,
  });

  @override
  State<CreateGroupModalContent> createState() => _CreateGroupModalContentState();
}

class _CreateGroupModalContentState extends State<CreateGroupModalContent> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final descriptionFocusNode = FocusNode();
  final isPrivate = ValueNotifier<bool>(false);
  final selectedThumbnail = ValueNotifier<String>('');
  final autoValidate = ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: 'Create a group',
      child: AppKeyboardAction(
        bothPlatform: true,
        disableScroll: true,
        actions: [
          KeyboardActionsItem(focusNode: descriptionFocusNode),
        ],
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ValueListenableBuilder<AutovalidateMode>(
                  valueListenable: autoValidate,
                  builder: (context, autoValidateValue, child) {
                    return Form(
                      key: formKey,
                      autovalidateMode: autoValidateValue,
                      child: Column(
                        children: [
                          const VSpace(height: 16),
                          ValueListenableBuilder<String>(
                              valueListenable: selectedThumbnail,
                              builder: (context, selectedThumbnailValue, child) {
                                if (selectedThumbnailValue.isNotEmpty) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: kGreenColor10,
                                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(20)),
                                      image: DecorationImage(
                                        image: FileImage(File(selectedThumbnailValue)),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    width: double.infinity,
                                    height: AppThemeUtil.height(200),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: AppThemeUtil.width(8),
                                            vertical: AppThemeUtil.height(4),
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          decoration: ShapeDecoration(
                                            color: kBlackColor30,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppThemeUtil.radius(8))),
                                            shadows: const [
                                              BoxShadow(
                                                color: kBlackColor30,
                                                blurRadius: 2.5,
                                              ),
                                            ],
                                          ),
                                          child: Row(
                                            children: [
                                              ZSvgIcon(
                                                SvgAsset.pen,
                                                size: AppThemeUtil.radius(20),
                                                color: kWhiteColor,
                                              ),
                                              const HSpace(width: 8),
                                              const Text('Change image').regular().fontSize(12).color(kWhiteColor),
                                            ],
                                          ),
                                        ).onPressed(() async {
                                          if (await PermissionUtil.getStoragePermission()) {
                                            String? croppedFile = await MediaFileUtil.getPickedImage();
                                            if (croppedFile != null) {
                                              if (!context.mounted) return;
                                              selectedThumbnail.value = croppedFile;
                                            }
                                          }
                                        }),
                                      ],
                                    ).paddingOnly(bottom: 12, right: 12),
                                  );
                                }
                                return DashedBorder(
                                  radius: Radius.circular(AppThemeUtil.radius(20)),
                                  color: kGreenColor30,
                                  child: Container(
                                    decoration: BoxDecoration(color: kGreenColor10, borderRadius: BorderRadius.circular(AppThemeUtil.radius(20))),
                                    width: double.infinity,
                                    height: AppThemeUtil.height(200),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: AppThemeUtil.width(96),
                                          height: AppThemeUtil.height(64),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
                                            color: kGreenColor5,
                                          ),
                                          child: CircleAvatar(
                                            backgroundColor: Colors.transparent,
                                            child: ZSvgIcon(
                                              SvgAsset.gallery,
                                              size: AppThemeUtil.radius(32),
                                            ),
                                          ),
                                        ),
                                        const VSpace(height: 12),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            ZSvgIcon(
                                              SvgAsset.plus,
                                              size: AppThemeUtil.radius(12),
                                              color: kGreenColor,
                                            ),
                                            const HSpace(width: 8),
                                            const Text('Upload a group thumbnail').regular().color(kGreenColor).fontSize(14).letterSpacing(-0.2)
                                          ],
                                        ),
                                      ],
                                    ),
                                  ).onPressed(() async {
                                    if (await PermissionUtil.getStoragePermission()) {
                                      String? croppedFile = await MediaFileUtil.getPickedImage();
                                      if (croppedFile != null) {
                                        if (!context.mounted) return;
                                        selectedThumbnail.value = croppedFile;
                                      }
                                    }
                                  }),
                                );
                              }),
                          const VSpace(height: 32),
                          AppInputField(
                            hintText: 'Group name',
                            controller: nameController,
                            validator: (value) {
                              if (value!.isEmpty) return 'Group name field must be empty';
                              return null;
                            },
                          ),
                          const VSpace(height: 16),
                          AppInputField(
                            hintText: 'Group description',
                            controller: descriptionController,
                            focusNode: descriptionFocusNode,
                            maxLine: 3,
                            counterText: 'Optional',
                          ),
                          const VSpace(height: 28),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Private').regular().fontSize(14).color(kWhiteColor60),
                              ValueListenableBuilder<bool>(
                                  valueListenable: isPrivate,
                                  builder: (context, isPrivateValue, child) {
                                    return AppSwitchButton(
                                      value: isPrivateValue,
                                      onChanged: (value) {
                                        isPrivate.value = value;
                                      },
                                    );
                                  })
                            ],
                          ),
                          const VSpace(height: 48),
                          AppPrimaryButton(
                            onPressed: () async {
                              if (selectedThumbnail.value.isEmpty) {
                                AppDialog.showWarningAlert(context, 'Upload group thumbnail');
                                return;
                              }

                              if (formKey.currentState!.validate()) {
                                // final base64Image = await MediaFileUtil.convertFileToBase64();
                                await context.read<GroupViewModel>().createGroup(
                                  context,
                                  requestBody: {
                                    'groupImage': selectedThumbnail.value,
                                    'name': nameController.text,
                                    'description': descriptionController.text,
                                    'isPrivate': isPrivate.value.toString(),
                                  },
                                );
                              } else {
                                autoValidate.value = AutovalidateMode.onUserInteraction;
                              }
                            },
                            text: 'Create',
                            minWidth: double.infinity,
                          ),
                        ],
                      ),
                    );
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
