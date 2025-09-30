import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import '../utils/strings.dart';


class CustomSolidButton extends StatelessWidget {
  final String label;
  final String fontFamily;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double fontSize;
  final double width;
  final double height;
  final double borderRadius;
  final EdgeInsets padding;

  const CustomSolidButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.fontFamily = strSourceSansProRegular,
    this.color = AppColor.primaryColor,
    this.textColor = Colors.white,
    this.width = double.infinity,
    this.height = 25,
    this.fontSize = 18,
    this.borderRadius = 8.0,
    this.padding = const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: SizedBox(
        width: width,
        height: height, // Makes the button full width
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: textColor,
            backgroundColor: color,
            padding: padding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
          onPressed: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(1.0),
            child: Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: fontSize,
                fontFamily: fontFamily,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
