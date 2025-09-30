import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import 'custom_text_form_field.dart';
import 'standard_text.dart';

class CustomLabelTextInput extends StatelessWidget {
  const CustomLabelTextInput({
    super.key,
    required this.label,
    this.hintText = "Enter",
    this.isPassword = false,
    this.textColor = AppColor.colorA3A3A3,
    this.isTextEditable = true,
    required this.textController,
    this.keyboardType = TextInputType.text,
    this.maxlines = 1,
    this.validator,
    this.onChanged,
    this.inBetweenPading = 10,
    this.padding = const EdgeInsets.all(0),
  });

  final String label;
  final String hintText;
  final int maxlines;
  final Color textColor;
  final bool isPassword;
  final bool isTextEditable;
  final TextEditingController textController;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final double inBetweenPading;
  final Function(String)? onChanged;

  final EdgeInsets padding;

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
          CustomTextFormField(
            hintText: hintText,
            isTextEditable: isTextEditable,
            isPassword: isPassword,
            controller: textController,
            keyboardType: keyboardType,
            maxlines: maxlines,
            textColor: textColor,
            // prefixIcon: Icons.email,
            validator: validator,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
