import 'dart:async';

import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/pages/otp_page/otp_page.variables.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OTPPageController extends GetxController with OTPPageVariables {
  @override
  void onInit() {
    super.onInit();
    startTimer();
  }
  void onSubmitOTP(String otp) {
    debugPrint("OTP Entered: $otp");
    Get.toNamed(AppPaths.addProfilePage);
  }
  void startTimer() {
    isTimerRunning.value = true;
    timer.value = 60;
    Timer.periodic(Duration(seconds: 1), (Timer timers) {
      if (timer.value > 0) {
        timer.value = timer.value - 1;
      } else {
        isTimerRunning.value = false;
        timers.cancel();
      }
    });
  }
}