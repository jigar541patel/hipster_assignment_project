import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hipster_assignment_project/features/homepage/presentation/screens/home_screen.dart';
import 'package:hipster_assignment_project/features/loginpage/presentation/screens/login_screen.dart';

import '../../features/splashpage/presentation/screens/splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.splashScreen,
    routes: Routes.routes,
  );
});

class Routes {
  static const String splashScreen = '/splashscreen';
  static const String loginScreen = '/login';
  static const String register = '/register';
  static const String homeScreen = '/homeScreen';

  static final routes = <GoRoute>[
    GoRoute(
      path: splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: loginScreen,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: homeScreen,
      builder: (context, state) => const HomeScreen(),
    ),
  ];
}
