import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';
import 'package:property_management/features/Authorizedoffice/presentation/views/widgets/follow_button.dart';
import 'package:property_management/features/office/presentation/views/widgets/star_rating.dart';

class OfficeDetailsRowSection extends StatelessWidget {
  final OfficeDetailsModel office;
  const OfficeDetailsRowSection({super.key, required this.office});

  @override
  Widget build(BuildContext context) {
    final String isFollowed;
    if (office.isFollowed == null) {
      isFollowed = 'null';
    } else if (office.isFollowed == true) {
      isFollowed = 'true';
    } else if (office.isFollowed == false) {
      isFollowed = 'false';
    } else {
      isFollowed = ' ';
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Row(
        children: [
          CircleAvatar(
            radius: 45.h,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: NetworkImageWidget(
                width: 90.h,
                height: 90.h,
                imageurl: office.image,
              ),
            ),
          ),
          SizedBox(width: 12.h),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(office.name, style: Styles.styleBold20),
                Text(
                  'followers : ${office.followersCount}',
                  style: Styles.styleRegular14.copyWith(color: lightGreen),
                ),
                if (office.rating != null)
                  Text(
                    'My rating : ${office.rating}',
                    style: Styles.styleRegular16.copyWith(color: lightGreen),
                  ),
                SizedBox(height: 4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StarRating(rating: office.rate),
                    FollowButton(id: office.id, isFollowed: isFollowed),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
