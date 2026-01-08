import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fitness/core/constants/assets.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/src/shared_widgets/common/svg_icon.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/common.dart';
import '../../../core/constants/text_style.dart';
import '../../../core/domain/models/select_options/dropdown_item_model.dart';
import '../../../core/utils/app_theme_util.dart';

class AppDropdown extends StatelessWidget {
  final void Function(String?)? onChanged;
  final List<DropdownItemModel> listItems;
  final String hintText;
  final String? Function(String?)? validator;
  final double dropdownMaxHeight;
  final Offset? dropDownOffset;
  final Color? customBorderColor;
  final double? roundedBorderSize;
  final String helperText;
  final bool hasHeight;
  final Color? helperStyleColor;
  final double? helperHeight;
  final String? counterText;
  final Color? counterTextColor;
  final bool filled;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  const AppDropdown({
    super.key,
    this.onChanged,
    required this.listItems,
    this.hintText = '',
    this.validator,
    this.dropdownMaxHeight = 220,
    this.dropDownOffset,
    this.customBorderColor,
    this.roundedBorderSize,
    this.helperText = ' ',
    this.hasHeight = true,
    this.helperStyleColor,
    this.helperHeight,
    this.counterText = '',
    this.counterTextColor,
    this.filled = true,
    this.suffixIcon,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
      ),
      child: DropdownButtonFormField2(
        isExpanded: true,
        hint: Text(
          hintText,
        ).semiBold().fontSize(16.0).color(kWhiteColor),
        iconStyleData: IconStyleData(
          icon: ZSvgIcon(
            SvgAsset.altArrowDown,
            size: AppThemeUtil.radius(24),
            color: kWhiteColor,
          ),
        ),
        validator: validator,
        onChanged: onChanged,
        decoration: InputDecoration(
          fillColor: kDisabledColor,
          filled: filled,
          hintText: hintText,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          counterText: counterText,
          helperText: helperText,
          isDense: true,
          hintStyle: kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(16.0),
            color: kWhiteColor.withOpacity(0.6),
            letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
          ),
          helperStyle: kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(14.0),
            color: helperStyleColor?? AppThemeUtil.getThemeColor(kPrimaryBlack),
            height: helperHeight?? 0.1,
          ),
          counterStyle: kSemiBoldFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(10),
            color: AppThemeUtil.getThemeColor(counterTextColor?? kPrimaryBlack),
            letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
          ),
          errorStyle: kRegularFontStyle.copyWith(
            fontSize: AppThemeUtil.fontSize(14.0),
            color: AppThemeUtil.getThemeColor(kError600),
            letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppThemeUtil.width(14.0),
            vertical: AppThemeUtil.height(16.0),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(AppThemeUtil.radius(roundedBorderSize?? 12.0))),
            borderSide: BorderSide(color: AppThemeUtil.getThemeColor(kError600), width: 1.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(AppThemeUtil.radius(roundedBorderSize?? 12.0))),
            borderSide: BorderSide(color: AppThemeUtil.getThemeColor(kError600), width: 1.0),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: customBorderColor ?? Colors.transparent, width: 1.0),
            borderRadius: BorderRadius.all(Radius.circular(AppThemeUtil.radius(roundedBorderSize?? 12.0))),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: customBorderColor??  Colors.transparent, width: 1.0),
            borderRadius: BorderRadius.all(Radius.circular(AppThemeUtil.radius(roundedBorderSize?? 12.0))),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: customBorderColor?? AppThemeUtil.getThemeColor(kGreenColor), width: 2.0),
            borderRadius: BorderRadius.all(Radius.circular(AppThemeUtil.radius(roundedBorderSize?? 12.0))),
          ),
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: dropdownMaxHeight,
          width: (MediaQuery.of(context).size.width-(kWidthPadding+kWidthPadding)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(16)),
            border: Border.all(color: kPrimary400),
            color: kPrimary400,
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.06),
                spreadRadius: 0,
                blurRadius: 15,
                offset: Offset(0, 10),
              ),
            ],
          ),
          offset: dropDownOffset?? const Offset(0, -3),
        ),
        items: listItems.map((item) {
          return DropdownItem<String>(
            value: item.value,
            child: Text(
              item.label,
            ).regular().fontSize(16.0).color(kWhiteColor),
          );
        }).toList(),
      ),
    );
  }
}
