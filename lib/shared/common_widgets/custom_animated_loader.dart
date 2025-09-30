import 'dart:ui';

import 'package:flutter/material.dart';


import '../utils/app_color.dart';

class CustomAnimatedLoader extends StatelessWidget {
  final strTitle;

  const CustomAnimatedLoader({super.key, this.strTitle});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blur and dark overlay
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Container(
            color: AppColor.whiteColor.withOpacity(0.4),
          ),
        ),

        // Loader with animation
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(
                  color: AppColor.primaryColor,
                  strokeWidth: 3,
                ),
                const SizedBox(height: 16),
                Text(
                  strTitle ?? "   Loading   ",
                  style: const TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
