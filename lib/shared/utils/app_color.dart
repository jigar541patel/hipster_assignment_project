import 'package:flutter/material.dart';
import 'package:hipster_assignment_project/shared/utils/strings.dart';


class AppColor {
  //// Add A App All Statics Colors.
  static const Color primaryColor = Color(0xff013274);
  static const Color primaryTransparentColor = Color(0x2f023b78);

  static const Color whiteColor = Colors.white;
  static const Color blackColor = Colors.black;
  static const Color bgColor = Color(0xFFE5E5E5);
  static const Color color6A6A6A = Color(0xFF6A6A6A);
  static const Color colorF0F0F0 = Color(0xFFF0F0F0);
  static const Color textHeadingColor = Color(0xFF4D4D4D);
  static const Color textColor = Color(0xFF2B2B2B);
  static const Color backgroundColor = Color(0xFFEEEDF8);
  static const Color whiteLightColor = Color(0xFFFBFBFB);
  static const Color color5E2DFA = Color(0xFF5e2dfa);

  static const Color greenColor = Color(0xff0d9500);
  static const Color yellowColor = Color(0xffffd823);
  static const Color primaryDarkColor = Color.fromARGB(255, 5, 106, 194);
  static const Color colorDFDFDFTrans = Color(0xA3D5D5D5);
  static const Color color4D4D = Color(0xFF4D4D4D);
  static const Color color9292 = Color(0xFF929292);
  static const Color colorA3A3A3 = Color(0xFFA3A3A3);

  static const Color colorErrorFF3257 = Color(0xFFFF3257);
  static const Color colorCommonCardBG = Color.fromRGBO(224, 225, 238, 1);
}

class AppTextStyle {
  static const TextStyle inputHintText = TextStyle(
      color: AppColor.color9292,
      fontSize: 17,
      fontFamily: strSourceSansProRegular);
  static const TextStyle inputText = TextStyle(
      color: AppColor.textColor,
      fontSize: 17,
      fontFamily: strSourceSansProRegular);
}

class AppButtonStyle {
  static ButtonStyle iconButtonStyle(Color bgColor) {
    return IconButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: bgColor,
      padding: const EdgeInsets.all(0.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
      ),
    );
  }
}
