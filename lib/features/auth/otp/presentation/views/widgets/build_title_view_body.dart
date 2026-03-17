// Features/Otp/presentation/views/widgets/build_title_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';

class BuildTitleViewBody extends StatelessWidget {
  const BuildTitleViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'OTP Verification',
      style: Styles.styleBold24.copyWith(height: 1.24),
    );
  }
}
