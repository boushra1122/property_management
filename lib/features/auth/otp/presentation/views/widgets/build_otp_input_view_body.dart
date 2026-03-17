// features/auth/otp/presentation/views/widgets/build_otp_input_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_otp_input.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';

class BuildOtpInputViewBody extends StatelessWidget {
  final List<TextEditingController> controllers = List.generate(
    5,
    (_) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(5, (_) => FocusNode());
  BuildOtpInputViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(5, (index) {
          return CustomOTPInput(
            controller: context.read<OtpCubit>().controllers[index],
            onChanged: (value) {
              if (value.isNotEmpty && index < 4) {
                focusNodes[index + 1].requestFocus();
              }
            },
            focusNode: focusNodes[index],
            index: index,
            width: 50.h,
            height: 50.h,
            borderColor: appTheme.colorFF2743,
            focusBorderColor: appTheme.colorFF2743,
            textColor: appTheme.colorFF4C5B,
            fontSize: 25.fSize,
            backgroundColor: appTheme.transparentCustom,
            focusBackgroundColor: Colors.white,
            hasError: false,
            keyboardType: TextInputType.numberWithOptions(),
          );
        }),
      ),
    );
  }
}
