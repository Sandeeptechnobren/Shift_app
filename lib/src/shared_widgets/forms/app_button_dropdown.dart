import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fitness/core/extensions/widgets/text_extension.dart';
import 'package:fitness/core/utils/app_theme_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/domain/models/select_options/dropdown_item_model.dart';

class AppButtonDropdown extends StatelessWidget {
  const AppButtonDropdown({
    super.key,
    this.customButton,
    required this.listItems,
    this.onChanged,
    this.width = 160,
    this.offset,
    this.dropdownPadding,
    this.menuItemPadding,
  });

  final Widget? customButton;
  final List<DropdownItemModel> listItems;
  final void Function(DropdownItemModel?)? onChanged;
  final double width;
  final Offset? offset;
  final EdgeInsetsGeometry? dropdownPadding;
  final EdgeInsetsGeometry? menuItemPadding;

@override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2(
        customButton: customButton,
        items: listItems.map((item) {
          return DropdownItem<DropdownItemModel>(
            value: item,
            child: Text(
              item.label,
            ).regular().fontSize(16.0).color(kWhiteColor),
          );
        }).toList(),
        onChanged: onChanged,
        dropdownStyleData: DropdownStyleData(
          width: AppThemeUtil.width(width),
          padding: dropdownPadding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppThemeUtil.radius(12)),
            color: kPrimary400,
          ),
          offset: offset?? const Offset(0, -8),
        ),
        menuItemStyleData: MenuItemStyleData(
          padding: menuItemPadding?? EdgeInsets.symmetric(horizontal: AppThemeUtil.width(16)),
        ),
      ),
    );
  }
}
