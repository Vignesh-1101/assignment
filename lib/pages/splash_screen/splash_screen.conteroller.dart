import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/pages/splash_screen/splash_screen.variable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController with SplashScreenVariables {
  @override
  Future<void> onInit() async {
    super.onInit();
    debugPrint('[SplashScreenController] onInit called ✅');
    await init();
  }

  Future<void> init() async {
    debugPrint('[SplashScreenController] init called ✅');
    await Future.delayed(Duration(seconds: 2));
    Get.toNamed(AppPaths.loginPage);
  }
}
