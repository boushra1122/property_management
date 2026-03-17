// Features/Otp/presentation/views/widgets/build_description_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class BuildDescriptionViewBody extends StatelessWidget {
  const BuildDescriptionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: Styles.styleMedium16.copyWith(height: 1.31),
          children: [
            TextSpan(
              text: 'Enter the OTP sent to',
              style: Styles.styleSemiBold18,
            ),
            TextSpan(text: ' Your Email', style: Styles.styleBold17),
          ],
        ),
      ),
    );
  }
}
