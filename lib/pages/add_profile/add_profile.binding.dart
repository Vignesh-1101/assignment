import 'package:assignement/pages/add_profile/add_profile.cotroller.dart';
import 'package:get/get.dart';

class AddProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AddProfileController());
  }
}