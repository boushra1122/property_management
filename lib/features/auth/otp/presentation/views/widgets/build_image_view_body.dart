// Features/Otp/presentation/views/widgets/build_image_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/assets.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_image_view.dart';

class BuildImageViewBody extends StatelessWidget {
  const BuildImageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomImageView(
      imagePath: ImageConstant.imgUndrawconfirmed81ex1,
      height: 242.h,
      width: 230.h,
      fit: BoxFit.contain,
    );
  }
}
