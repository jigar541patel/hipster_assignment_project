import 'package:flutter/material.dart';

import '../utils/app_images.dart';

class TabbarTitle extends StatelessWidget {
  const TabbarTitle({
    super.key,
    required this.iconSize,
  });

  final Size iconSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          AppAssets.icAppIcon,
          height: iconSize.height * 0.035,
          width: iconSize.width * 0.05,
        ),
      ],
    );
  }
}
