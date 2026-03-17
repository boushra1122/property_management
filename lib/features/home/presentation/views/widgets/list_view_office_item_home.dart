import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/presentation/views/widgets/star_rating.dart';

class ListViewOfficeItemHome extends StatelessWidget {
  const ListViewOfficeItemHome({
    super.key,
    required this.itemWidth,
    required this.itemHeight,
    required this.image,
    required this.officeName,
    required this.state,
    required this.city,
    required this.followersCount,
    required this.rate,
  });

  final double itemWidth;
  final double itemHeight;
  final String image;
  final String officeName;
  final String state;
  final String city;
  final int followersCount;
  final double rate;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 20.h, top: 10.h, bottom: 10.h),
      padding: EdgeInsets.all(10.h),
      height: itemHeight,
      width: itemWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: shadowColor!,
            offset: const Offset(0, 0),
            blurRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40.h,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: NetworkImageWidget(
                width: 80.h,
                height: 80.h,
                imageurl: image,
              ),
            ),
          ),
          SizedBox(width: 10.h),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(officeName, style: Styles.styleRegular14),
                FittedBox(
                  child: Text('$state - $city', style: Styles.styleRegular14),
                ),
                Spacer(),
                StarRating(rating: rate),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
