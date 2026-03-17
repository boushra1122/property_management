// Features/Otp/presentation/views/widgets/successicon_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class SuccessiconViewBody extends StatelessWidget {
  const SuccessiconViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 106.h,
      width: 106.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: kListColor2),
        border: Border.all(color: Color.fromARGB(255, 1, 70, 35), width: 3.h),
        borderRadius: BorderRadius.circular(53.h),
      ),
      child: Center(
        child: Container(
          height: 40.h, // حجم المربع
          width: 40.h,
          decoration: BoxDecoration(
            color: appTheme.whiteCustom, // لون المربع لو حبيت
            border: Border.all(color: appTheme.colorFF4D6A, width: 2.h),
            borderRadius: BorderRadius.circular(
              8.h,
            ), // اختياري لو تبيه مربع بزوايا مدورة
          ),
          child: Center(
            child: Icon(Icons.check, size: 35.h, color: appTheme.colorFF4D6A),
          ),
        ),
      ),
    );
  }
}
