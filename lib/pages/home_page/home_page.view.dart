import 'package:assignement/constants/app.assets.dart';
import 'package:assignement/pages/home_page/home_page.controller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:assignement/widgets/product_card.dart';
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
                _buildSectionTitle("Categories"),
                const SizedBox(height: 20),
                _buildCategoryList(),
                const SizedBox(height: 20),
                _buildSectionTitle("Products"),
                const SizedBox(height: 20),
                _buildProductSection(420),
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
    return Column(
      children: [
        CarouselSlider.builder(
          carouselController: controller.carouselController,
          itemCount: 5,
          itemBuilder: (context, index, realIdx) {
            return ProductCard(
              image: AppAssets.pbVideo,
              title: 'ABC Videos',
              price: '₹3000',
              rating: 4.6,
              isActive: true,
              height: cardHeight,
              profileImage: AppAssets.personImage,
              userId: '230942944',
              designation: 'Designation',
            );
          },
          options: CarouselOptions(
            enableInfiniteScroll: false,
            initialPage: 0,
            height:
                cardHeight, // <-- keep only card height, avoid wrapping it in SizedBox
            onPageChanged:
                (index, reason) => controller.currentPage.value = index,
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: Colors.white,
      ),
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
