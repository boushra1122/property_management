// features/auth/otp/presentation/views/widgets/continuebuttton_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_continue_button.dart';

class ContinuebutttonViewBody extends StatelessWidget {
  final Function(BuildContext) onNext;
  const ContinuebutttonViewBody({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 1.h),
      child: Builder(
        builder: (innerContext) {
          return CustomContinueButton(
            text: 'Continue',
            onPressed: () {
              print('📍 context في ContinuebutttonViewBody: $innerContext');
              onNext(innerContext);
            },
          );
        },
      ),
    );
  }
}
