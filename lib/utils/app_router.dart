
import 'package:go_router/go_router.dart';

import 'package:fast_seva_home_services/views/splash_screen.dart';
import 'package:fast_seva_home_services/views/login_screen.dart';
import 'package:fast_seva_home_services/views/sing_up_screen.dart';

import '../widgets/Custom_Navigation_bar.dart';

class AppRouter {
  static final GoRouter route = GoRouter(
    initialLocation: '/splash',

    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),

      GoRoute(
        path: '/navigationBar',
        builder: (context, state) => const CustomNavigationBar(),
      ),
    ],
  );
}
