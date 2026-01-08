
import 'package:fitness/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/text_style.dart';
import '../../../core/utils/app_theme_util.dart';

class AppInputField extends StatelessWidget {
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final String? hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextAlign textAlign;
  final int? maxLength;
  final TextEditingController? controller;
  final bool readOnly;
  final bool filled;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final void Function()? onTap;
  final TextCapitalization textCapitalization;
  final String helperText;
  final bool hasHeight;
  final Color? customBorderColor;
  final Color? helperStyleColor;
  final void Function(PointerDownEvent)? onTapOutside;
  final TextInputAction textInputAction;
  final double? helperHeight;
  final String? counterText;
  final Color? counterTextColor;
  final int? maxLine;
  final void Function(String)? onFieldSubmitted;
  final bool autofocus;
  final Iterable<String>? autofillHints;
  final bool autocorrect;
  final bool enableSuggestions;
  final double? roundedBorderSize;
  final Color? fillColor;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final EdgeInsetsGeometry? contentPadding;

  const AppInputField({
    super.key,
    this.onChanged,
    this.validator,
    this.hintText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textAlign = TextAlign.left,
    this.maxLength,
    this.controller,
    this.readOnly = false,
    this.filled = true,
    this.suffixIcon,
    this.prefixIcon,
    this.focusNode,
    this.inputFormatters,
    this.onTap,
    this.textCapitalization = TextCapitalization.none,
    this.helperText = ' ',
    this.hasHeight = true,
    this.customBorderColor,
    this.helperStyleColor,
    this.onTapOutside,
    this.textInputAction = TextInputAction.done,
    this.helperHeight,
    this.counterText = '',
    this.maxLine = 1,
    this.counterTextColor,
    this.onFieldSubmitted,
    this.autofocus = false,
    this.autofillHints,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.roundedBorderSize,
    this.fillColor,
    this.hintStyle,
    this.style,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: onTapOutside,
      onTap: onTap,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textAlign: textAlign,
      maxLines: maxLine,
      style: style?? kSemiBoldFontStyle.copyWith(
        fontSize: AppThemeUtil.fontSize(16.0),
        color: AppThemeUtil.getThemeColor(kWhiteColor),
        letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
      ),
      onChanged: onChanged,
      validator: validator,
      maxLength: maxLength,
      readOnly: readOnly,
      controller: controller,
      textCapitalization: textCapitalization,
      focusNode: focusNode,
      inputFormatters: inputFormatters,
      cursorColor: AppThemeUtil.getThemeColor(kWhiteColor),
      onFieldSubmitted: onFieldSubmitted,
      autofocus: autofocus,
      autofillHints: autofillHints,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      decoration: InputDecoration(
        fillColor: fillColor?? kDisabledColor,
        filled: filled,
        hintText: hintText,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        counterText: counterText,
        helperText: helperText,
        isDense: true,
        hintStyle: hintStyle?? kRegularFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(16.0),
          color: kWhiteColor.withOpacity(0.6),
          letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
        ),
        helperStyle: kRegularFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(14.0),
          color: helperStyleColor?? AppThemeUtil.getThemeColor(kWhiteColor60),
          height: helperHeight?? 0.1,
        ),
        counterStyle: kSemiBoldFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(10),
          color: AppThemeUtil.getThemeColor(counterTextColor?? kWhiteColor60),
          letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
        ),
        errorStyle: kRegularFontStyle.copyWith(
          fontSize: AppThemeUtil.fontSize(14.0),
          color: AppThemeUtil.getThemeColor(kError600),
          letterSpacing: AppThemeUtil.getLetterSpacing(-1.1),
        ),
        contentPadding: contentPadding?? EdgeInsets.symmetric(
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
    );
  }
}
