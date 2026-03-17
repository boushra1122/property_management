import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class StarRating extends StatelessWidget {
  final double rating;
  const StarRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(5, (index) {
        Icon icon;
        if (index < rating.floor()) {
          icon = Icon(FontAwesomeIcons.solidStar, color: yellow, size: 18.h);
        } else if (index < rating && rating - index >= 0.5) {
          icon = Icon(
            FontAwesomeIcons.starHalfStroke,
            color: yellow,
            size: 18.h,
          );
        } else {
          icon = Icon(FontAwesomeIcons.star, color: Colors.grey, size: 18.h);
        }
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.h),
          child: icon,
        );
      }),
    );
  }
}
