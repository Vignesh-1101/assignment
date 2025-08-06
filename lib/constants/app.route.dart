import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/pages/add_profile/add_profile.binding.dart';
import 'package:assignement/pages/add_profile/add_profile.view.dart';
import 'package:assignement/pages/home_page/home_page.binding.dart';
import 'package:assignement/pages/home_page/home_page.view.dart';
import 'package:assignement/pages/loign_page/loign_page.binding.dart';
import 'package:assignement/pages/loign_page/loign_page.view.dart';
import 'package:assignement/pages/otp_page/otp_page.binding.dart';
import 'package:assignement/pages/otp_page/otp_page.view.dart';
import 'package:assignement/pages/splash_screen/splash_screen.binding.dart';
import 'package:assignement/pages/splash_screen/splash_screen.view.dart';
import 'package:get/route_manager.dart';

class AppRoute {
  AppRoute._();
  static final initial = GetPage(
    name: AppPaths.splashScreen,
    page: () => SplashScreenView(),
    binding: SplashScreenBinding(),
  );
  static final route = [
    GetPage(
      name: AppPaths.splashScreen,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AppPaths.loginPage,
      page: () => LoginPageView(),
      binding: LoginPageBinding(),
    ),
    GetPage(
      name: AppPaths.otpPage,
      page: () => OTPPageView(),
      binding: OTPPageBinding(),
    ),
    GetPage(
      name: AppPaths.addProfilePage,
      page: () => AddProfileView(),
      binding: AddProfileBinding(),
    ),
    GetPage(
      name: AppPaths.homePage,
      page: () => HomePageView(),
      binding: HomePageBinding(),
    ),
  ];
}
