import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/pages/loign_page/loign_page.variables.dart';
import 'package:get/get.dart';

class LoginPageController extends GetxController with LoginPageVariables {
  void validatePhoneNumber() {
    if (phoneNumberController.text.trim().isEmpty) {
      isValidate.value = true;
    } else {
      isValidate.value = false;
      Get.toNamed(AppPaths.otpPage);
    }
  }
}