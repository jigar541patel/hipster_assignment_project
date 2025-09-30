import 'package:flutter/material.dart';

import '../utils/app_color.dart';

class CustomSizedIconButton extends StatelessWidget {
  const CustomSizedIconButton({
    super.key,
    this.width = 32,
    this.height = 32,
    required this.icon,
    this.iconSize = 23,
    this.iconColor = AppColor.primaryColor,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(0.0),
    this.borderRadius = 8.0,
    this.onPressed,
  });

  final double width;
  final double height;
  final IconData icon;
  final double iconSize;
  final Color iconColor;
  final Color? backgroundColor;
  final EdgeInsets padding;
  final double borderRadius;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: IconButton(
        style: IconButton.styleFrom(
          foregroundColor: iconColor,
          backgroundColor: backgroundColor,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: iconColor,
          size: iconSize,
        ),
      ),
    );
  }
}