import 'package:carousel_slider/carousel_controller.dart';
import 'package:get/get.dart';

mixin HomePageVariables {
  final CarouselSliderController carouselController =
      CarouselSliderController();

  RxInt currentPage = 0.obs;
}
