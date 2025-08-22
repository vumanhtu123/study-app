import 'package:get/get.dart';
import 'package:study_vn/app/modules/onboarding/onboarding.controller.dart';
import 'package:study_vn/app/modules/onboarding/onboarding.view.dart';
import 'package:study_vn/app/modules/splash/splash.controller.dart';
import 'package:study_vn/app/modules/splash/splash.view.dart';

import 'app.routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
  ];
}
