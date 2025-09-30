import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import 'standard_text.dart';

class AnimatedSwitch extends StatefulWidget {
  final String? strLeftSideName;
  final String? strRightSideName;
  final bool isActive;
  final Function changeStatus;

  const AnimatedSwitch(
      {super.key,
      this.strLeftSideName,
      this.strRightSideName,
      required this.changeStatus,
      required this.isActive});

  @override
  _AnimatedSwitchState createState() => _AnimatedSwitchState();
}

class _AnimatedSwitchState extends State<AnimatedSwitch> {
  var isEnabled = false;
  final animationDuration = const Duration(milliseconds: 500);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEnabled = widget.isActive;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // StandardText(
        //   label: widget.strLeftSideName ?? "",
        //   fontSize: 14,
        //   fontWeight: FontWeight.bold,
        // ),
        // const SizedBox(
        //   width: 5,
        // ),
        GestureDetector(
          onTap: () {
            setState(() {
              isEnabled = !isEnabled;
              widget.changeStatus(isEnabled);
            });
          },
          child: AnimatedContainer(
            height: 40,
            width: 70,
            duration: animationDuration,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: isEnabled
                  ? AppColor.greenColor
                  // Color(0xff565671)
                  : const Color(0xff989fd5),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  spreadRadius: 2,
                  blurRadius: 10,
                ),
              ],
            ),
            child: AnimatedAlign(
              duration: animationDuration,
              alignment:
                  isEnabled ? Alignment.centerRight : Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 5,
        ),
        StandardText(
          label:
              (isEnabled ? widget.strRightSideName : widget.strLeftSideName) ??
                  "",
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ],
    );
  }
}
