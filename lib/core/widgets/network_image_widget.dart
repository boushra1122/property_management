import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class NetworkImageWidget extends StatelessWidget {
  const NetworkImageWidget({
    super.key,
    required this.imageurl,
    this.height,
    this.width,
  });
  final String imageurl;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageurl,
      fit: BoxFit.cover,
      height: height,
      width: width ?? double.infinity,
      placeholder: (context, url) => SpinKitFadingCircle(color: lightGreen),
      errorWidget: (context, url, error) =>
          Icon(Icons.error, size: 30.h, color: red),
    );
  }
}
