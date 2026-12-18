import 'package:fast_seva_home_services/views/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter route = GoRouter(
    initialLocation: '/splash',

    routes: [
      GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),

      GoRoute(path: '/login', builder: (context, state) => SplashScreen()),

      GoRoute(path: '/signup', builder: (context, state) => SplashScreen()),

      GoRoute(
        path: '/navigationBar',
        builder: (context, state) => SplashScreen(),
      ),
    ],
  );
}
