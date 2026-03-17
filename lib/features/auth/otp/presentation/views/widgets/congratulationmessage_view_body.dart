// Features/Otp/presentation/views/widgets/congratulationmessage_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CongratulationmessageViewBody extends StatelessWidget {
  const CongratulationmessageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 293.h,
      padding: EdgeInsets.symmetric(horizontal: 40.h),
      child: Text(
        'Congratulations! You have been successfully authenticated',
        textAlign: TextAlign.center,
        style: Styles.styleSemiBold18.copyWith(height: 1.5),
      ),
    );
  }
}
