import 'package:assignement/pages/home_page/home_page.variables.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController with HomePageVariables {
  @override
  void onInit() {
    init();
    super.onInit();
  }

  void init() {
    selectValue.value = values.entries.first.key;
    selectoption.value = values.entries.first.value;
  }
}
