import 'package:go_router/go_router.dart';
import 'package:study_vn/presentation/features/onboarding/onboarding.screen.dart';

import '../presentation/features/test/cubit/test.cubit.dart';
import '../presentation/features/test/test.screen.dart';

class AppRouter {
  static GoRouter router(AuthCubit authCubit) {
    return GoRouter(
      initialLocation: '/onboarding',
      // refreshListenable: GoRouterRefreshStream(authCubit.stream),
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        // GoRoute(
        //   path: '/home',
        //   builder: (context, state) => const HomeScreen(),
        // ),
      ],
      redirect: (context, state) {
        // final isLoggedIn = authCubit.state.isSuccess == true;
        // final loggingIn = state.matchedLocation == '/login';
        //
        // if (!isLoggedIn && !loggingIn) return '/login'; // chưa login thì về login
        // if (isLoggedIn && loggingIn) return '/test';   // đã login rồi mà vẫn vào login thì chuyển test
        return null; // không đổi route
      },
    );
  }
}
