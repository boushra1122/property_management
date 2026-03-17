// features/auth/changeemail/presentation/views/widgets/changeemail_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_text_input.dart';
import 'package:property_management/features/auth/changeemail/presentation/manager/cubit/changeemail_cubit.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/successemail_view.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/forgetcurrentpassword_view_body.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/gotologin_view_body.dart';
import 'package:property_management/features/auth/changeemail/presentation/views/widgets/headercreatemail_view_body.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/backpage_view_body.dart';
import 'package:property_management/features/auth/otp/presentation/views/otpvertication_view.dart';

class ChangeemailViewBody extends StatelessWidget {
  const ChangeemailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChangeemailCubit>().resetEmailFields();
    });

    return BlocConsumer<ChangeemailCubit, ChangeemailState>(
      listener: (context, state) async {
        if (state is ChangeemailSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text(" change Email Successfully".tr)),
          );
          final newemail = context
              .read<ChangeemailCubit>()
              .newEmail
              .text
              .trim();

          await Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => OtpverticationView(
                email: newemail,
                onNext: (context) async {
                  if (!context.mounted) return;
                  await Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => SuccessemailView()),
                  );
                },
              ),
            ),
          );
        } else if (state is ChangeemailFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),
                  BackpageViewBody(),
                  SizedBox(height: 80.h),
                  HeadercreatemailViewBody(),
                  SizedBox(height: 30.h),
                  CustomTextInput(
                    controller: context.read<ChangeemailCubit>().newEmail,
                    hintText: "New Email".tr,
                    hintTextColor: appTheme.colorFF4D6A,
                    keyboardType: TextInputType.emailAddress,
                    fillColor: appTheme.gray50,
                    height: 60.h,
                    textColor: appTheme.blackCustom,
                    borderColor: appTheme.green255,
                    borderWidth: 2,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextInput(
                    obscureText: true,
                    controller: context
                        .read<ChangeemailCubit>()
                        .currentpassword,
                    hintText: "Current password".tr,
                    hintTextColor: appTheme.colorFF4D6A,
                    keyboardType: TextInputType.emailAddress,
                    fillColor: appTheme.gray50,
                    height: 60.h,
                    textColor: appTheme.blackCustom,
                    borderColor: appTheme.green255,
                    borderWidth: 2,
                  ),
                  SizedBox(height: 8.h),
                  ForgetcurrentpasswordViewBody(),
                  SizedBox(height: 40.h),
                  state is ChangeemailLoading
                      ? const Center(child: SpinKitFadingCircle(color: lightGreen))
                      : GotologinViewBody(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
