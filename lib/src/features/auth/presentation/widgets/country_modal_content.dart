
import 'package:fitness/core/constants/colors.dart';
import 'package:fitness/core/extensions/widgets/flexible_extension.dart';
import 'package:fitness/core/extensions/widgets/gesture_extension.dart';
import 'package:fitness/core/extensions/widgets/padding_extension.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/app_list_tile.dart';
import 'package:fitness/src/shared_widgets/common/network_image_view.dart';
import 'package:fitness/src/shared_widgets/forms/app_input_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/routing/app_navigator.dart';
import '../../../../../core/utils/app_theme_util.dart';
import '../../../../../core/view_models/base_view.dart';
import '../../../../shared_widgets/base/popup_modal_body.dart';
import '../../../../shared_widgets/common/error_response_message.dart';
import '../../../../shared_widgets/common/svg_icon.dart';
import '../../../../shared_widgets/common/zloading.dart';
import '../view_models/user_view_model.dart';

class CountryModalContent extends StatefulWidget {
  const CountryModalContent({
    super.key,
    this.showClose = true,
  });

  final bool showClose;


  @override
  State<CountryModalContent> createState() => _CountryModalContentState();
}

class _CountryModalContentState extends State<CountryModalContent> {
  final searchController = TextEditingController();
  final isSearching = ValueNotifier<bool>(false);

  @override
  void initState() {
    searchController.addListener(() {
      isSearching.value = searchController.text.isNotEmpty;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if(!mounted) return;
      await context.read<UserViewModel>().fetchCountries();
    });
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopupModalBody(
      title: 'COUNTRY',
      titleWidget: Container(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: kBorderColor))
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('COUNTRY').extraBold().fontSize(36.0).color(kWhiteColor).letterSpacing(-1.1).flexible(),
                if(widget.showClose)Container(
                  height: AppThemeUtil.radius(40.0),
                  width: AppThemeUtil.radius(40.0),
                  padding: EdgeInsets.all(AppThemeUtil.radius(8.0)),
                  decoration: BoxDecoration(
                      color: kGreenColor,
                      borderRadius: BorderRadius.circular(AppThemeUtil.radius(12))
                  ),
                  child: ZSvgIcon(
                    SvgAsset.close,
                    size: AppThemeUtil.radius(24.0),
                    color: kPrimaryBlack,
                  ),
                ).onPressed((){
                  AppNavigator.pop(context);
                }),
              ],
            ).paddingOnly(left: 16.0, right: 16.0, top: 12.0, bottom: 16),
            AppInputField(
              controller: searchController,
              hintText: 'Search',
              textInputAction: TextInputAction.search,
              onChanged: (value){
                context.read<UserViewModel>().filterCountry(value ?? '');
              },
            ).paddingSymmetric(horizontal: 16),
          ],
        ),
      ),
      child: BaseView<UserViewModel>(
        builder: (context, userConsumer, child){

          if(userConsumer.getComponentLoading('fetchCountries') && userConsumer.getCountries.isEmpty){
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(
                  child: ZLoading(),
                ).paddingAll(32),
              ],
            );
          }
          if(userConsumer.isComponentErrorType('fetchCountries')){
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

          return ValueListenableBuilder<bool>(
            valueListenable: isSearching,
            builder: (context, isSearchingValue, child) {
              return ListView.builder(
                shrinkWrap: true,
                itemCount: isSearchingValue ? userConsumer.getFilteredCountries.length : userConsumer.getCountries.length,
                itemBuilder: (context, index){
                  final country = isSearchingValue ? userConsumer.getFilteredCountries[index] : userConsumer.getCountries[index];
                  return AppListTile(
                    leading: NetworkImageView(
                      imageUrl: country.imageUrl,
                      width: AppThemeUtil.radius(40),
                      height: AppThemeUtil.radius(30),
                      radius: 4,
                    ),
                    title: Text(country.name).regular().fontSize(14).color(kWhiteColor),
                    onTap: (){
                      AppNavigator.pop(context, country);
                    },
                  ).paddingOnly(bottom: 16);
                },
              );
            }
          );
        },
      ),
    );
  }
}
