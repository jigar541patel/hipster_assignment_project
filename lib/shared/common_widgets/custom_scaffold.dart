import 'package:flutter/material.dart';


import '../common_widgets/tabbar_title.dart';
import '../common_widgets/custom_drawer.dart';
import '../utils/app_color.dart';

class CustomScaffold extends StatefulWidget {
  const CustomScaffold({super.key, required this.body, this.floatingButton});

  final Widget body;
  final FloatingActionButton? floatingButton;

  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  double currentHeight = 0;
  double currentWidth = 0;
  bool isOpen = false;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
            begin: const Offset(-1.0, 0.0), end: const Offset(0.0, 0.0))
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
  }

  void _toggleDrawer() {
    setState(() {
      isOpen = !isOpen;
      isOpen ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        title: Padding(
          padding: EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.15),
          child: TabbarTitle(iconSize: MediaQuery.of(context).size),
        ),
        leading: GestureDetector(
          onTap: _toggleDrawer,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _animation.value * 1.5708, // 90 degrees in radians
                child: Icon(
                  isOpen ? Icons.close : Icons.menu,
                  color: AppColor.whiteColor,
                  size: 28,
                ),
              );
            },
          ),
          //     IconButton(
          //   icon: const Icon(
          //     Icons.menu,
          //     color: Colors.white,
          //   ),
          //   onPressed: _toggleDrawer,
          // ),
        ),
      ),
      body: Stack(
        children: [
          widget.body,
          SlideTransition(
            position: _slideAnimation,
            child: const CustomDrawer(),
          ),
        ],
      ),
      floatingActionButton: widget.floatingButton ?? const SizedBox(),
    );
  }
}
