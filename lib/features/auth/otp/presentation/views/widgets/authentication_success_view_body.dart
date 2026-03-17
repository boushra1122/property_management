// features/auth/otp/presentation/views/widgets/authentication_success_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/congratulationmessage_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/continuebuttton_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/successicon_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/successtitle_view_body.dart';

class AuthenticationSuccessViewBody extends StatelessWidget {
  final Function(BuildContext) onNext;
  const AuthenticationSuccessViewBody({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      body: SingleChildScrollView(
        child: SizedBox(
          height: 833.h,
          width: 390.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SuccessiconViewBody(),
              SizedBox(height: 30.h),
              SuccesstitleViewBody(),
              SizedBox(height: 10.h),
              CongratulationmessageViewBody(),
              SizedBox(height: 40.h),
              ContinuebutttonViewBody(onNext: onNext),
            ],
          ),
        ),
      ),
    );
  }
}
