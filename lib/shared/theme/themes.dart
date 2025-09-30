import 'package:flutter/material.dart';


import '../utils/app_color.dart';

class Themes {
  static ThemeData lightTheme = ThemeData(
      primarySwatch: Colors.blue,
      brightness: Brightness.light,
      textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColor.color9292,
          selectionColor: AppColor.colorDFDFDFTrans),
      appBarTheme: const AppBarTheme(
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
          iconTheme: IconThemeData(color: Colors.black),
          backgroundColor: AppColor.backgroundColor,
          elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10)),
          hintStyle: const TextStyle(
            fontSize: 14,
            fontFamily: 'Poppins',
          )),
      filledButtonTheme: const FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColor.blackColor),
          foregroundColor: WidgetStatePropertyAll(AppColor.whiteColor),
          padding: WidgetStatePropertyAll(
              EdgeInsets.symmetric(vertical: 10, horizontal: 16)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
          ),
        ),
      ),
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: AppColor.textColor),
      textTheme: TextTheme(
          displayLarge: const TextStyle(
              letterSpacing: -1.5,
              fontSize: 48,
              fontFamily: 'Poppins',
              color: AppColor.textHeadingColor,
              fontWeight: FontWeight.bold),
          displayMedium: const TextStyle(
              letterSpacing: -1.0,
              fontSize: 40,
              fontFamily: 'Poppins',
              color: AppColor.textHeadingColor,
              fontWeight: FontWeight.bold),
          displaySmall: const TextStyle(
              letterSpacing: -1.0,
              fontSize: 32,
              fontFamily: 'Poppins',
              color: AppColor.textHeadingColor,
              fontWeight: FontWeight.bold),
          headlineMedium: const TextStyle(
              letterSpacing: -1.0,
              color: AppColor.textHeadingColor,
              fontSize: 28,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600),
          headlineSmall: const TextStyle(
              letterSpacing: -1.0,
              color: AppColor.textHeadingColor,
              fontSize: 24,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500),
          titleLarge: const TextStyle(
            color: AppColor.textColor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
          titleMedium: const TextStyle(
            color: AppColor.textColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
          titleSmall: const TextStyle(
            color: AppColor.textColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
          bodyLarge: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 16,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400),
          labelLarge: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
          bodySmall: TextStyle(
              color: Colors.grey.shade800,
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400),
          labelSmall: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 10,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              letterSpacing: -0.5))
      // textTheme: GoogleFonts.lexendTextTheme()
      );

  static ThemeData darkTheme = ThemeData(
    primaryColor: Colors.blue,
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
    textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColor.color9292,
        selectionColor: AppColor.colorDFDFDFTrans),
    scaffoldBackgroundColor: AppColor.backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.backgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    inputDecorationTheme: InputDecorationTheme(
        errorStyle: const TextStyle(color: AppColor.colorErrorFF3257),
        border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(10)),
        hintStyle: const TextStyle(
          fontSize: 14,
          fontFamily: 'Poppins',
        )),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: Colors.white),
    filledButtonTheme: const FilledButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(AppColor.blackColor),
        foregroundColor: WidgetStatePropertyAll(AppColor.whiteColor),
        padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 10, horizontal: 16)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10))),
        ),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateColor.resolveWith(
        (states) {
          if (states.contains(WidgetState.selected)) {
            return AppColor.color4D4D;
          } else {
            return AppColor.color4D4D;
          }
        },
      ),
    ),
    textTheme: TextTheme(
        displayLarge: TextStyle(
            letterSpacing: -1.5,
            fontSize: 48,
            color: Colors.grey.shade50,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold),
        displayMedium: TextStyle(
            letterSpacing: -1.0,
            fontSize: 40,
            fontFamily: 'Poppins',
            color: Colors.grey.shade50,
            fontWeight: FontWeight.bold),
        displaySmall: TextStyle(
            letterSpacing: -1.0,
            fontSize: 32,
            fontFamily: 'Poppins',
            color: Colors.grey.shade50,
            fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(
            letterSpacing: -1.0,
            color: Colors.grey.shade50,
            fontSize: 28,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(
            letterSpacing: -1.0,
            color: Colors.grey.shade50,
            fontSize: 24,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500),
        titleLarge: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 18,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500),
        titleMedium: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500),
        titleSmall: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 14,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 14,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400),
        labelLarge: const TextStyle(
            color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
        bodySmall: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 12,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500),
        labelSmall: TextStyle(
            color: Colors.grey.shade50,
            fontSize: 10,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400)),
    bottomAppBarTheme: const BottomAppBarTheme(color: AppColor.backgroundColor),
  );
}
