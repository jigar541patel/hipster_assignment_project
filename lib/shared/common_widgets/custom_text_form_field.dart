import 'package:flutter/material.dart';

import '../utils/app_color.dart';

class CustomTextFormField extends StatefulWidget {
  final String hintText;
  final String labelText;
  final TextEditingController? controller;
  final bool isPassword;
  final bool isTextEditable;
  final Color textColor;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final String? errorText;
  final int? maxlines;
  final String? Function(String?)? validator;

  // final RxString? Function(RxString?)? onChanged;
  final Function(String)? onChanged;

  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.labelText = "",
    this.controller,
    this.maxlines = 1,
    this.textColor = AppColor.textColor,
    this.isPassword = false,
    this.isTextEditable = true,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.validator,
    this.onChanged,
    this.errorText,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return
      Container(
        color: !widget.isTextEditable? Colors.grey[200] :null, // Background color here
        child:
      TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      enabled: widget.isTextEditable,
      style: AppTextStyle.inputText,
      maxLines: widget.maxlines,
      decoration: InputDecoration(

        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
        errorText: widget.errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: AppColor.primaryColor),
        ),
        hintStyle: AppTextStyle.inputHintText,

        // Show/hide password toggle icon
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility : Icons.visibility_off,
                ),
                color: AppColor.colorA3A3A3,
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                })
            : null,
      ),
      onChanged: (value) {
        if (widget.onChanged != null) {
          widget.onChanged!(value); // Trigger the callback if provided
        }
      },
      validator: widget.validator,
    ));
  }
}
