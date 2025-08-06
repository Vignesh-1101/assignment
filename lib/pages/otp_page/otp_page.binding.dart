import 'package:assignement/pages/otp_page/otp_page.controller.dart';
import 'package:get/get.dart';

class OTPPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OTPPageController());
  }
}
