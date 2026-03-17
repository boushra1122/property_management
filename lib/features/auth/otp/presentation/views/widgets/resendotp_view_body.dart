// features/auth/otp/presentation/views/widgets/resendotp_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';

class ResendotpViewBody extends StatelessWidget {
  const ResendotpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpState>(
      builder: (context, state) {
        final isLoading = state is ResendOtpLoading;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Resend OTP code?', style: Styles.styleSemiBold18),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                context.read<OtpCubit>().resendotp();
              },
              child: isLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child:  SpinKitFadingCircle(color: lightGreen),
                    )
                  : Text(
                      'OK',
                      style: TextStyleHelper.instance.title16.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
