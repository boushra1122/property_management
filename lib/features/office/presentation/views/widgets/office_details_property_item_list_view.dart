import 'package:flutter/material.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class OfficeDetailsPropertyItemListView extends StatelessWidget {
  const OfficeDetailsPropertyItemListView({super.key, required this.images});
  final List<String> images;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(right: 10.h),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              bottomLeft: Radius.circular(35),
            ),
            child: NetworkImageWidget(
              width: MediaQuery.sizeOf(context).height * 0.34,
              imageurl: images[index],
            ),
          ),
        ),
      ),
    );
  }
}
