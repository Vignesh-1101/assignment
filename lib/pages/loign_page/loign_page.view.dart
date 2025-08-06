import 'package:animate_do/animate_do.dart';
import 'package:assignement/constants/app.assets.dart';
import 'package:assignement/pages/loign_page/loign_page.controller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class LoginPageView extends GetResponsiveView<LoginPageController> {
  LoginPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeInDown(
                duration: Duration(milliseconds: 500),
                delay: Duration(milliseconds: 500),
                child: SizedBox(
                  height: 378,
                  child: Image.asset(AppAssets.loginImage),
                ),
              ),
              const SizedBox(height: 80),
              FadeInUp(
                duration: Duration(milliseconds: 1000),
                delay: Duration(milliseconds: 1000),
                child: Text(
                  "Login With Your Mobile Number",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              FadeInUp(
                duration: Duration(milliseconds: 1000),
                delay: Duration(milliseconds: 1000),
                child: Text(
                  "Lorem Ipsum is simply dummy text",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFA7A9B7),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              FadeInUp(
                duration: Duration(milliseconds: 1000),
                delay: Duration(milliseconds: 1000),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2A2D3E), Color(0xFF1F2128)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFF3A3F55), width: 1),
                  ),
                  child: IntlPhoneField(
                    validator: (value) {
                      if (value == null ||
                          value.completeNumber.trim().isEmpty) {
                        controller.isValidate.value = true;
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    },

                    controller: controller.phoneNumberController,
                    autovalidateMode: AutovalidateMode.disabled,
                    disableLengthCheck: true,
                    initialValue: null,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter your number',
                      hintStyle: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    dropdownTextStyle: TextStyle(
                      color: Color(0xFFA7A9B7),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    dropdownIcon: Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFFA7A9B7),
                      size: 20,
                    ),
                    initialCountryCode: 'JP',
                    onChanged: (phone) {
                      debugPrint(phone.completeNumber);
                    },

                    textAlign: TextAlign.start,
                    textAlignVertical: TextAlignVertical.center,
                  ),
                ),
              ),
              Obx(
                () =>
                    controller.isValidate.value
                        ? Text(
                          'Please enter a valid phone number',
                          style: TextStyle(color: Colors.red),
                        )
                        : SizedBox.shrink(),
              ),

              const SizedBox(height: 30),

              FadeInUp(
                duration: Duration(milliseconds: 1500),
                delay: Duration(milliseconds: 1500),
                child: SizedBox(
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
                      controller.validatePhoneNumber();
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF9D4EDD), Color(0xFFEA517C)],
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
            ],
          ),
        ),
      ),
    );
  }
}
