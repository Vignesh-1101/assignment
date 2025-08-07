import 'package:animate_do/animate_do.dart';
import 'package:assignement/constants/app.assets.dart';
import 'package:assignement/pages/home_page/home_page.controller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:assignement/widgets/product_card.dart';
import 'package:assignement/widgets/swipeable_product_card.dart';
import 'package:assignement/widgets/video_ad_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageView extends GetResponsiveView<HomePageController> {
  HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonBackground(
      lightbg: true,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCarouselSection(190),
                const SizedBox(height: 20),
                _buildSectionTitle(context, "Categories"),
                const SizedBox(height: 20),
                _buildCategoryList(),
                const SizedBox(height: 20),
                _buildSectionTitle(context, "Products"),
                const SizedBox(height: 20),
                // _buildProductSection(420),
                _buildProductSection(420),
                const SizedBox(height: 20),
                _buildSectionTitle(context, "Sort", slideLabel: true),
                const SizedBox(height: 20),
                _buildSortSection(420),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipOval(
          child: Image.asset(AppAssets.personImage, fit: BoxFit.contain),
        ),
      ),
      title: const Text(
        "Home",
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        const Icon(CupertinoIcons.search, size: 24, color: Colors.white),
        const SizedBox(width: 20),
        const Icon(CupertinoIcons.bell, size: 24, color: Colors.white),
        const SizedBox(width: 20),
        Container(
          width: 60,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Icon(
            CupertinoIcons.chat_bubble_text,
            size: 24,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget _buildCarouselSection(double height) {
    return Column(
      children: [
        SizedBox(
          height: height,
          child: CarouselSlider.builder(
            carouselController: controller.carouselController,
            itemCount: 5,
            itemBuilder: (context, index, realIdx) {
              return VideoAdCard(
                image: AppAssets.cameraImage,
                title: "ABC${controller.currentPage.value}",
                subtitle: "ABC${controller.currentPage.value}",
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              enableInfiniteScroll: false,
              enlargeCenterPage: true,
              initialPage: 0,
              height: 190,
              onPageChanged:
                  (index, reason) => controller.currentPage.value = index,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(() {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              bool isActive = controller.currentPage.value == index;
              return GestureDetector(
                onTap: () => controller.carouselController.animateToPage(index),
                child: Container(
                  width: isActive ? 20.0 : 9.0,
                  height: 3,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 4.0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: isActive ? Colors.purple : Colors.white,
                  ),
                ),
              );
            }),
          );
        }),
      ],
    );
  }

  Widget _buildProductSection(double cardHeight) {
    // return Obx(() {
    return SizedBox(
      height: cardHeight,
      child: SwipeableProductCard(
        key: ValueKey(1),
        index: 1,
        isActive: true,
        height: cardHeight,
        onSwipeLeft: () {
          controller.unfavoriteItem.add(1);
        },
        onSwipeRight: () {
          controller.favoriteItem.add(1);
        },
      ),
    );
    // });
  }

  Widget _buildSortSection(double height) {
    return Obx(
      () => ProductCard(
        image: controller.selectoption.value,
        title: 'ABC Videos',
        price: '₹3000',
        rating: 4.6,
        isActive: true,
        height: height,
        profileImage: AppAssets.personImage,
        userId: '230942944',
        designation: 'Designation',
      ),
    );
  }

  // Widget _buildProductSection(double cardHeight) {
  //   return Column(
  //     children: [
  //       CarouselSlider.builder(
  //         carouselController: controller.carouselController,
  //         itemCount: 5,
  //         itemBuilder: (context, index, realIdx) {
  //           return ProductCard(
  //             image: AppAssets.pbVideo,
  //             title: 'ABC Videos',
  //             price: '₹3000',
  //             rating: 4.6,
  //             isActive: true,
  //             height: cardHeight,
  //             profileImage: AppAssets.personImage,
  //             userId: '230942944',
  //             designation: 'Designation',
  //           );
  //         },
  //         options: CarouselOptions(
  //           enableInfiniteScroll: false,
  //           initialPage: 0,
  //           height:
  //               cardHeight, // <-- keep only card height, avoid wrapping it in SizedBox
  //           onPageChanged:
  //               (index, reason) => controller.currentPage.value = index,
  //         ),
  //       ),
  //       const SizedBox(height: 20),
  //       Obx(() {
  //         return Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: List.generate(5, (index) {
  //             bool isActive = controller.currentPage.value == index;
  //             return GestureDetector(
  //               onTap: () => controller.carouselController.animateToPage(index),
  //               child: Container(
  //                 width: isActive ? 20.0 : 9.0,
  //                 height: 3,
  //                 margin: const EdgeInsets.symmetric(
  //                   vertical: 8.0,
  //                   horizontal: 4.0,
  //                 ),
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(10),
  //                   color: isActive ? Colors.purple : Colors.white,
  //                 ),
  //               ),
  //             );
  //           }),
  //         );
  //       }),
  //     ],
  //   );
  // }

  Widget _buildSectionTitle(
    BuildContext context,
    String title, {
    bool? slideLabel = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        slideLabel!
            ? InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  builder: (BuildContext context) {
                    return ListView(
                      shrinkWrap: true,
                      children:
                          controller.values.entries.map((option) {
                            return ListTile(
                              title: Row(
                                children: [
                                  Text(
                                    option.key,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  // Icon(CupertinoIcons.selec)
                                ],
                              ),
                              onTap: () {
                                controller.selectValue.value = option.key;
                                controller.selectoption.value = option.value;
                                Navigator.pop(context); // close the sheet
                              },
                            );
                          }).toList(),
                    );
                  },
                );
              },

              child: Row(
                children: [
                  Obx(
                    () => Text(
                      controller.selectValue.value,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: Colors.white),
                ],
              ),
            )
            : SizedBox.shrink(),
      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(8),
            width: 110,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF2E2E2E), Color(0xFF1C1C1C)],
              ),
            ),
            child: Column(
              children: [
                Image.asset(AppAssets.abcVideo),
                const SizedBox(height: 10),
                const Text(
                  "ABC video",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
