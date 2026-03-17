import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';

class PropertyImageSlider extends StatelessWidget {
  const PropertyImageSlider({
    super.key,
    required this.imagesPath,
    required this.onImageChanged,
    required this.autoPlay,
    this.height,
    this.viewportFraction,
  });

  final List<dynamic> imagesPath;
  final Function(int index) onImageChanged;
  final bool autoPlay;
  final double? height, viewportFraction;
  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: imagesPath.map((e) => NetworkImageWidget(imageurl: e)).toList(),
      options: CarouselOptions(
        autoPlayInterval: const Duration(seconds: 2),
        autoPlayAnimationDuration: const Duration(milliseconds: 1200),
        height: height ?? MediaQuery.sizeOf(context).height * 0.27,
        viewportFraction: viewportFraction ?? 1,
        autoPlay: autoPlay,
        onPageChanged: (index, reason) => onImageChanged(index),
      ),
    );
  }
}

class PropertyImagesCarousel extends StatelessWidget {
  final List<dynamic> images;

  const PropertyImagesCarousel({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return Center(
        child: Text(
          'No Images',
          style: Styles.styleSemiBold16.copyWith(color: red),
        ),
      );
    }
    return CarouselSlider(
      options: CarouselOptions(
        height: MediaQuery.sizeOf(context).height * 0.27,
        enlargeCenterPage: true,
        autoPlay: true,
        viewportFraction: 0.9,
        autoPlayInterval: const Duration(seconds: 2),
        autoPlayAnimationDuration: const Duration(milliseconds: 1200),
      ),
      items: images.map((img) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: NetworkImageWidget(imageurl: img),
        );
      }).toList(),
    );
  }
}
