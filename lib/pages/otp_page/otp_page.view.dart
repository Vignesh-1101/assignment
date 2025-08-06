import 'package:assignement/pages/otp_page/otp_page.controller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OTPPageView extends GetResponsiveView<OTPPageController> {
  OTPPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1),
                ),
                child: IconButton(
                  onPressed: Get.back,
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Verification Page',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "We have sent the code verification to \n your number ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 300,
                child: PinCodeTextField(
                  controller: controller.otpController,
                  appContext: context,
                  length: 4,
                  onChanged: (value) {
                    if (value.length == 4) {
                      controller.isButtonEnabled.value = true;
                    } else {
                      controller.isButtonEnabled.value = false;
                    }
                  },
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(10),
                    fieldHeight: 59,
                    fieldWidth: 68,
                    activeFillColor: Colors.white,
                    selectedFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    activeColor: Colors.white,
                    selectedColor: Colors.white,
                    inactiveColor: Colors.white,
                    errorBorderColor: Colors.red,
                    errorBorderWidth: 2,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              //show timer
              Center(
                child: Obx(
                  () =>
                      controller.isTimerRunning.value
                          ? Text(
                            '00:${controller.timer.value}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                          : Text(''),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  onPressed: () {
                    if (controller.isButtonEnabled.value) {
                      controller.onSubmitOTP(controller.otpController.text);
                    }
                  },
                  child: Obx(
                    () => Ink(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors:
                              controller.isButtonEnabled.value
                                  ? [Color(0xFF9D4EDD), Color(0xFFEA517C)]
                                  : [
                                    Color(0xFF9D4EDD).withValues(alpha: 0.5),
                                    Color(0xFFEA517C).withValues(alpha: 0.5),
                                  ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text(
                          'Continue',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Did not receive the code? ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: 'Resend Code',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
