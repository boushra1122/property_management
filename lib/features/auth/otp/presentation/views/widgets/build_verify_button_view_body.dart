// features/auth/otp/presentation/views/widgets/build_verify_button_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_continue_button.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';

class BuildVerifyButtonViewBody extends StatelessWidget {
  const BuildVerifyButtonViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OtpCubit>();
    return CustomContinueButton(
      text: 'Verify',
      onPressed: () {
        final otpCode = cubit.controllers.map((c) => c.text).join();
        final hasEmptyField = cubit.controllers.any(
          (c) => c.text.trim().isEmpty,
        );

        if (otpCode.length < 5 || hasEmptyField) {
          showSnackBar(
            context,
            'Please enter the full 5-digit verification code',
          );

          return;
        }

        cubit.verifyemail();
      },
      textColor: appTheme.whiteCustom,
      borderRadius: 30.h,
      isEnabled: true,
    );
  }
}
