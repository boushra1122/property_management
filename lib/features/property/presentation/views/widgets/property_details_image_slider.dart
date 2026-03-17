import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/image_viewer_page.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';

class PropertyDetailsImageSlider extends StatelessWidget {
  final List<dynamic> images;

  const PropertyDetailsImageSlider({super.key, required this.images});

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
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(
        height: MediaQuery.sizeOf(context).height * 0.27,
        enlargeCenterPage: true,
        autoPlay: true,
        viewportFraction: 0.9,
        autoPlayInterval: const Duration(seconds: 2),
        autoPlayAnimationDuration: const Duration(milliseconds: 1200),
      ),
      itemBuilder: (context, index, realIndex) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ImageViewerPage(
                  images: images.map((e) => e.toString()).toList(),
                  initialIndex: index,
                ),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: NetworkImageWidget(imageurl: images[index]),
          ),
        );
      },
    );
  }
}
