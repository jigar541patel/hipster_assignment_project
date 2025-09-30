import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import 'standard_text.dart';

class CustomScaffoldNormal extends StatelessWidget {
  const CustomScaffoldNormal({
    super.key,
    required this.title,
    required this.body,
    this.customBackButton,
    this.customActions
  });

  final String title;
  final Widget body;
  final Widget? customBackButton;
  final List<Widget>? customActions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: AppColor.primaryColor,
        centerTitle: true,
        title: StandardText(
          label: title,
          fontSize: MediaQuery.of(context).size.width * 0.05,
          color: AppColor.whiteColor,
          fontWeight: FontWeight.w400,
        ),
        leading: customBackButton,
        actions: customActions,
      ),
      body: body,
    );
  }
}
