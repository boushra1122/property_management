// features/user/Editprofile&setting/presentation/views/widgets/editprofileheader_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/assets.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/core1/widgets/custom_image_view.dart';

class EditprofileheaderViewBody extends StatelessWidget {
  const EditprofileheaderViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 225.h,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageConstant.imgVectorBlueGray600),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 40.h, left: 104.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgVectorWhiteA700,
              height: 44.h,
              width: 39.h,
            ),
            SizedBox(width: 12.h),
            Text(
              'Edit Profile',
              style: TextStyleHelper.instance.title20Bold.copyWith(
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
