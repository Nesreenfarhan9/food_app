import 'package:flutter/material.dart';

// ignore: must_be_immutable
class OfferBannerSlider extends StatelessWidget {
  OfferBannerSlider({super.key, required this.controller});
  List<String> banners = [
    "assets/images/image_banner.png",
    "assets/images/image_banner3.jpeg",
    "assets/images/image_banner2.jpg",
    "assets/images/image_banner4.png",
  ];
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        itemCount: banners.length,
        controller: controller,

        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(3),
              child: Image.asset(banners[index], fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
