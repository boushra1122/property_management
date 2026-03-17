// features/auth/otp/presentation/views/widgets/otpvertication_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/auth/otp/presentation/manager/otp/cubit/otp_cubit.dart';
import 'package:property_management/features/auth/otp/presentation/views/authenticationsuccess_view.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/build_description_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/build_image_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/build_otp_input_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/build_title_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/build_verify_button_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/widgets/resendotp_view_body.dart';

class OtpverticationViewbody extends StatefulWidget {
  final Function(BuildContext) onNext;
  final String email;

  const OtpverticationViewbody({
    super.key,
    required this.onNext,
    required this.email,
  });

  @override
  State<OtpverticationViewbody> createState() => _OtpverticationViewbodyState();
}

class _OtpverticationViewbodyState extends State<OtpverticationViewbody> {
  late String email;
  late String otpcode;

  @override
  void initState() {
    super.initState();
    email = widget.email;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OtpCubit>().setEmail(email);
    });
    Future.microtask(() {
      context.read<OtpCubit>().resetControllers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("OTP Verified Successfully")),
          );
          otpcode = context.read<OtpCubit>().getOtpCode;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AuthenticationsuccessView(onNext: widget.onNext),
            ),
          );
        } else if (state is OtpFailure) {
          showSnackBar(context, state.errMessage);
        } else if (state is ResendOtpSuccess) {
          showSnackBar(context, "OTP Resend Successfully");
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BuildImageViewBody(),
                  SizedBox(height: 32.h),
                  BuildTitleViewBody(),
                  SizedBox(height: 16.h),
                  BuildDescriptionViewBody(),
                  SizedBox(height: 10.h),
                  BuildOtpInputViewBody(),
                  SizedBox(height: 50.h),
                  state is OtpLoading
                      ? const SpinKitFadingCircle(color: lightGreen)
                      : BuildVerifyButtonViewBody(),
                  SizedBox(height: 16.h),
                  ResendotpViewBody(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
