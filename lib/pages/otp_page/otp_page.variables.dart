import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin OTPPageVariables {
  TextEditingController otpController = TextEditingController();
  RxBool isButtonEnabled = false.obs;
  RxBool isTimerRunning = false.obs;
  RxInt timer = 0.obs;
}