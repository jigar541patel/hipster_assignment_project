import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';

import '../utils/app_color.dart';
import 'standard_text.dart';

class CustomLabelDropdown<T> extends StatelessWidget {
  const CustomLabelDropdown({
    super.key,
    required this.label,
    this.hintText = "Select",
    this.isEditable = true,
    this.inBetweenPading = 10,
    this.padding = const EdgeInsets.all(0),
    this.items = const [],
    this.valueChanged,
    this.selectedValue,
    this.validator,
  });

  final String label;
  final String hintText;
  final bool isEditable;
  final double inBetweenPading;
  final EdgeInsets padding;
  final List<T> items;
  final Function(T? value)? valueChanged;
  final T? selectedValue;
  final FormFieldValidator<T>? validator;

  String getItemTitle(T item) {
    if (item is DropableModel) {
      return item.dropItemTitle;
    } else if (item is String) {
      return item;
    }
    return item.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StandardText(
            label: label,
            color: AppColor.blackColor,
            fontSize: 18,
            align: TextAlign.start,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: inBetweenPading),
          DropdownSearch<T>(
            selectedItem: selectedValue,
            items: items,
            enabled: isEditable,
            itemAsString: getItemTitle,
            validator: validator,
            onChanged: valueChanged,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            dropdownDecoratorProps: DropDownDecoratorProps(
              dropdownSearchDecoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyle.inputHintText,
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColor.color9292),
                ),
              ),
            ),
            popupProps: PopupProps.menu(
              showSearchBox: true,
              searchFieldProps: const TextFieldProps(
                decoration: InputDecoration(
                  hintText: "Search...",
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

abstract class DropableModel {
  String get dropItemTitle;
}
