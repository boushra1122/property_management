import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_item.dart';

class DotsIndicatorSection extends StatelessWidget {
  const DotsIndicatorSection({
    super.key,
    required this.widget,
    required int currentImageIndex,
  }) : _currentImageIndex = currentImageIndex;

  final PropertyItem widget;
  final int _currentImageIndex;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 70.h,
      child: DotsIndicator(
        animate: true,
        animationDuration: Duration(milliseconds: 400),
        dotsCount: widget.property.images.length,
        position: _currentImageIndex.toDouble(),
        decorator: DotsDecorator(
          activeSize: Size(15.h, 15.h),
          color: Colors.white,
          activeColor: lightGreen,
          size: Size(12.h, 12.h),
        ),
      ),
    );
  }
}
