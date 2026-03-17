import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class TopLeftInnerCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double avatarRadius = 28.h;
    double topOffset = 25.h;
    double leftOffset = 30.h;
    double paddingGap = 6.h;
    Path rectPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    Path ovalPath = Path()
      ..addOval(
        Rect.fromLTWH(
          leftOffset - avatarRadius - paddingGap - 4.h,
          topOffset - avatarRadius - paddingGap - 4.h,
          (avatarRadius + paddingGap + 2.h) * 2,
          (avatarRadius + paddingGap + 2.h) * 2,
        ),
      );

    return Path.combine(PathOperation.difference, rectPath, ovalPath);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
