
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/error_response_message.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../../domain/models/gender/gender_model.dart';
import '../view_models/user_view_model.dart';

class GenderModalContent extends StatefulWidget {
  const GenderModalContent({
    super.key,
    this.selectedGender,
  });

  final GenderModel? selectedGender;


  @override
  State<GenderModalContent> createState() => _GenderModalContentState();
}

class _GenderModalContentState extends State<GenderModalContent> {
  final selectedGender = ValueNotifier<GenderModel?>(null);

  @override

  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      selectedGender.value = widget.selectedGender;
      await context.read<UserViewModel>().fetchGenders();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: 'GENDER',
      child: BaseView<UserViewModel>(
        builder: (context, userConsumer, child){

          if(userConsumer.getComponentLoading('fetchGenders') && userConsumer.getGenders.isEmpty){
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(
                  child: ZLoading(),
                ).paddingAll(32),
              ],
            );
          }
          if(userConsumer.isComponentErrorType('fetchGenders')){
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: ErrorResponseMessage(
                    message: userConsumer.componentErrorType?['error']?? '',
                    onRetry: () async{
                      await context.read<UserViewModel>().fetchAgeRanges();
                    },
                  ),
                ),
              ],
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            itemCount: userConsumer.getGenders.length,
            itemBuilder: (context, index){
              final gender = userConsumer.getGenders[index];
              return ValueListenableBuilder<GenderModel?>(
                valueListenable: selectedGender,
                builder: (context, selectedGenderValue, child) {
                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: kPrimary100,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12.0)),
                        border: Border.all(color: selectedGenderValue?.gender == gender.gender? kGreenColor: Colors.transparent)
                    ),
                    padding: EdgeInsets.all(AppThemeUtil.width(20)),
                    child: Row(
                      children: [
                        if((gender.gender).toLowerCase() == 'male') ZSvgIcon(
                          SvgAsset.male,
                          size: AppThemeUtil.radius(24.0),
                        ).paddingOnly(right: 6),
                        if((gender.gender).toLowerCase() == 'female') ZSvgIcon(
                          SvgAsset.female,
                          size: AppThemeUtil.radius(24.0),
                        ).paddingOnly(right: 6),
                        Text(gender.gender).bold().fontSize(16.0).color(kWhiteColor).alignCenterLeft(),
                      ],
                    ),
                  ).onPressed(() async{
                    selectedGender.value = gender;
                    await Future.delayed(const Duration(milliseconds: 200));
                    if(!context.mounted) return;
                    AppNavigator.pop(context, gender);
                  }).paddingOnly(bottom: 16);
                },
                child: Text(gender.gender).bold().fontSize(16.0).color(kWhiteColor).alignCenterLeft(),
              );
            },
          );
        },
      ),
    );
  }
}
