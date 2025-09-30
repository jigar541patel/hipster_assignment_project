// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';


import '../utils/app_color.dart';
import 'standard_text.dart';

class CustomTagView extends StatelessWidget {
  const CustomTagView({
    super.key,
    required this.name,
    this.bgColor,
    this.fontSize = 15,
    this.padding = const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
  });

  final String name;
  final Color? bgColor;
  final double fontSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: StandardText(
        label: name,
        fontSize: fontSize,
        color: AppColor.whiteColor,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
