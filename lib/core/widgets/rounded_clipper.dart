import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class RoundedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double radius = 25.h;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(
      Offset(size.width - radius, size.height),
      radius: Radius.elliptical(radius + 10.h, radius),
      clockwise: false,
    );
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
