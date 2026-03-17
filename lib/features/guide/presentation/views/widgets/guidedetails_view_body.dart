// Features/guide/presentation/views/widgets/guidedetails_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/assets.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_image_view.dart';
import 'package:property_management/features/guide/presentation/views/widgets/scrollbartheme_view_body.dart';

class GuidedetailsViewBody extends StatelessWidget {
  final String placeTitle;
  final String description;

  const GuidedetailsViewBody({
    super.key,
    required this.placeTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25.h, vertical: 40.h),
          child: Container(
            height: 690.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: kListColor4,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(150.h),
                bottomLeft: Radius.circular(150.h),
              ),
            ),
            padding: EdgeInsets.all(20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imglocation,
                  height: 80.h,
                  width: 80.h,
                  color: red,
                ),
                SizedBox(height: 16.h),
                ScrollbarthemeViewBody(
                  placeTitle: placeTitle,
                  description: description,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
