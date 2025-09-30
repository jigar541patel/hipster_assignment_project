import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../../../shared/utils/app_images.dart';
import '../../../../shared/utils/routes.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  String? strToken;
  double currentHeight = 0;
  double currentWidth = 0;

  @override
  void initState() {
    super.initState();

    delayedChangedScreen();
  }

  @override
  Widget build(BuildContext context) {
    currentHeight = MediaQuery.sizeOf(context).height;
    currentWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset(
                  alignment: AlignmentDirectional.center,
                  AppAssets.welcomeLogin,
                  height: currentHeight * 0.15,
                  fit: BoxFit.fill,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void delayedChangedScreen() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () {
        context.go(Routes.loginScreen);
      });
    });
  }
}
