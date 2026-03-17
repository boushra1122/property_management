import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';

class MyPropertyImagesCarousel extends StatelessWidget {
  final List<PropertyImage> images;

  const MyPropertyImagesCarousel({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return  Center(child: Text('No Images',style: Styles.styleSemiBold16.copyWith(color: red),));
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
          child: NetworkImageWidget(
            imageurl: img.imageUrl),
        );
      }).toList(),
    );
  }
}
