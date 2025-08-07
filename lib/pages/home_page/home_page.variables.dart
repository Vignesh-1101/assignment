import 'package:assignement/constants/app.assets.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:get/get.dart';

mixin HomePageVariables {
  final CarouselSliderController carouselController =
      CarouselSliderController();

  RxInt currentPage = 0.obs;
  final RxList<int> products = RxList<int>([0, 1, 2, 3, 4]);
  final List favoriteItem = [];
  final List unfavoriteItem = [];
  final Map<String, String> values = {
    "one": AppAssets.abcVideo,
    "two": AppAssets.pbVideo,
  };
  RxString selectValue = "".obs;
  RxString selectoption = "".obs;
}
