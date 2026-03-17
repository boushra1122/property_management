// features/auth/changepassword/presentation/views/widgets/forgetpassword_view_body.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/header_section.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/widgets/custom_text_input.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/forgetpassword_cubit.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/creatpassword_view.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/widgets/sendcode_view_body.dart';

class ForgetpasswordViewBody extends StatelessWidget {
  const ForgetpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ForgetpasswordCubit>().resetEmail();
    });

    return BlocConsumer<ForgetpasswordCubit, ForgetpasswordState>(
      listener: (context, state) async {
        if (state is ForgetpasswordSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar( SnackBar(content: Text("Successfully".tr)));
          final emailforget = context
              .read<ForgetpasswordCubit>()
              .emailController
              .text
              .trim();
          await Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => CreatpasswordView(email: emailforget),
            ),
          );
        } else if (state is ForgetpasswordFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(
              MediaQuery.sizeOf(context).height * 0.2,
            ),
            child: HeaderSection(
              title: 'Forgot Password ?'.tr,
              height: 0.2,titleSize: 22,
              topPadding: 0,
            ),
          ),
          body: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.h),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t worry! It occurs. Please enter the email address linked with your account.'.tr,
                      style: Styles.styleRegular16,
                    ),
                    SizedBox(height: 30.h),
                    CustomTextInput(
                      controller: context
                          .read<ForgetpasswordCubit>()
                          .emailController,
                      hintText: "Enter Your Email".tr,
                      hintTextColor: appTheme.colorFF4D6A,
                      keyboardType: TextInputType.emailAddress,
                      fillColor: appTheme.gray50,
                      height: 60.h,
                      textColor: appTheme.blackCustom,
                      borderColor: appTheme.green255,
                      focusColor: appTheme.green255,
                      borderWidth: 2,
                    ),
                    SizedBox(height: 30.h),
                    state is ForgetpasswordLoading
                        ? const Center(
                            child: SpinKitFadingCircle(color: lightGreen),
                          )
                        : SendcodeViewBody(),
                    SizedBox(height: 150.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
