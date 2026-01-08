
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/align_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/routing/app_navigator.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:fitness/core/view_models/base_view.dart';
import 'package:fitness/src/features/auth/presentation/view_models/user_view_model.dart';
import 'package:fitness/src/shared_widgets/common/zloading.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/error_response_message.dart';
import '../../domain/models/age_range/age_range_model.dart';

class AgeRangeModalContent extends StatefulWidget {
  const AgeRangeModalContent({
    super.key,
    this.selectedRange,
  });

  final AgeRangeModel? selectedRange;


  @override
  State<AgeRangeModalContent> createState() => _AgeRangeModalContentState();
}

class _AgeRangeModalContentState extends State<AgeRangeModalContent> {
  final selectedRange = ValueNotifier<AgeRangeModel?>(null);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      selectedRange.value = widget.selectedRange;
      await context.read<UserViewModel>().fetchAgeRanges();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: 'AGE RANGE',
      child: BaseView<UserViewModel>(
        builder: (context, userConsumer, child){

          if(userConsumer.getComponentLoading('fetchAgeRanges') && userConsumer.getAgeRanges.isEmpty){
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(
                  child: ZLoading(),
                ).paddingAll(32),
              ],
            );
          }
          if(userConsumer.isComponentErrorType('fetchAgeRanges')){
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
            itemCount: userConsumer.getAgeRanges.length,
            itemBuilder: (context, index){
              final ageRange = userConsumer.getAgeRanges[index];
              return ValueListenableBuilder<AgeRangeModel?>(
                valueListenable: selectedRange,
                builder: (context, selectedRangeValue, child) {
                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: kPrimary100,
                        borderRadius: BorderRadius.circular(AppThemeUtil.radius(12.0)),
                      border: Border.all(color: selectedRangeValue?.id == ageRange.id? kGreenColor : Colors.transparent)
                    ),
                    padding: EdgeInsets.all(AppThemeUtil.width(20)),
                    child: child,
                  ).onPressed(() async{
                    selectedRange.value = ageRange;
                    await Future.delayed(const Duration(milliseconds: 200));
                    if(!context.mounted) return;
                    AppNavigator.pop(context, ageRange);
                  }).paddingOnly(bottom: 16);
                },
                child: Text(ageRange.group).bold().fontSize(16.0).color(kWhiteColor).alignCenterLeft(),
              );
            },
          );
        },
      ),
    );
  }
}
