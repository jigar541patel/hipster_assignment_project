import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:logger/logger.dart';

import '../utils/app_color.dart';
import 'standard_text.dart';

Logger logger = Logger(
  // Customize the printer
  printer: PrettyPrinter(
    methodCount: 0,
    colors: true,
    printEmojis: true,
  ),
);

class CommonWidgets {

  static showCommonErrorToast({required String message}) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.red,
      textColor: AppColor.whiteColor,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
    );
  }

  static Future<bool?> showYesNoDialog({
    required BuildContext context,
    String title = 'Confirmation',
    String content = 'Are you sure?',
    String yesText = 'Yes',
    String noText = 'No',
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false, // force user to tap a button
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(noText),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(yesText),
            ),
          ],
        );
      },
    );
  }

  static void showSnackBar(
      BuildContext context, String type, String message) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.white),
          const SizedBox(width: 8),
          Expanded(child: Text(message)),
        ],
      ),
    ));
  }

  static void showSuccessToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static void showFailToast(
      {required BuildContext context, String? title, required String message}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(child: Text(title ?? "")),
              ],
            ),
            Text(message,style: const TextStyle(color: AppColor.whiteColor),),
          ],
        ),
        backgroundColor: Colors.red[400],
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static Future<bool> checkInternetConnection() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult.first != ConnectivityResult.none;
  }

  static Future<void> showNoInternetToast(BuildContext context) async {
    showFailToast(
        context: context,
        title: "No internet",
        message: "Please check internet connection");
  }
}

EdgeInsets commonTextFieldPadding(double baseValue) {
  return EdgeInsets.only(
      left: baseValue * 0.010,
      right: baseValue * 0.010,
      top: baseValue * 0.004,
      bottom: baseValue * 0.008);
}

//get dynamic width, height padding from ratio with minimum value
// extension DynamicPaddingContext on BuildContext {
//   double getDynamicPadding(
//       {bool isHeight = false, double percentage = 0, double minimum = 8}) {
//     final baseValue = isHeight ? mediaQuerySize.height : mediaQuerySize.width;
//     final finalValue =
//         [baseValue * (percentage / 100), minimum].reduce(max).toDouble();
//     //logger.d("isHeight : $isHeight, percentage : $percentage, minimum : $minimum, finalValue : $finalValue");
//     return finalValue;
//   }
// }

class TitleValueWidget extends StatelessWidget {
  const TitleValueWidget({
    super.key,
    required this.title,
    this.value,
  });

  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        StandardText(
          label: title,
          fontSize: 17,
          color: AppColor.textColor,
          fontWeight: FontWeight.w600,
        ),
        if (value != null) ...[
          const SizedBox(width: 4),
          StandardText(
            label: value!,
            fontSize: 15,
            color: AppColor.textColor,
            fontWeight: FontWeight.w400,
          ),
        ]
      ],
    );
  }
}

class CommonCard extends StatelessWidget {
  const CommonCard({
    super.key,
    required this.body,
    this.value,
    this.currentHeight,
    this.elevation,
    this.bgColor = AppColor.colorCommonCardBG,
  });

  final Widget body;
  final double? elevation;
  final double? currentHeight;
  final String? value;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: currentHeight! * 0.25,
        child: Card(
          color: bgColor,
          elevation: elevation,
          child: Container(
              padding:  EdgeInsets.all(
                currentHeight! * 0.01,
              ),
              child: body),
        ));
  }


}


