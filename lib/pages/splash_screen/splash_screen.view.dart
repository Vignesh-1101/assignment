import 'package:assignement/constants/app.assets.dart';
import 'package:assignement/pages/splash_screen/splash_screen.conteroller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        body: Center(
          child: Container(
            decoration: BoxDecoration(shape: BoxShape.circle),
            height: 134,
            width: 134,
            child: ClipOval(child: Image.asset(AppAssets.appLogo)),
          ),
        ),
      ),
    );
  }
}
