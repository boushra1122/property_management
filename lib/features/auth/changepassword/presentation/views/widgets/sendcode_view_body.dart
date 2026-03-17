// features/auth/changepassword/presentation/views/widgets/sendcode_view_body.dart
// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/forgetpassword_cubit.dart';

class SendcodeViewBody extends StatelessWidget {
  const SendcodeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgetpasswordCubit>();
    final isLoading =
        context.watch<ForgetpasswordCubit>().state is ForgetpasswordLoading;

    return Padding(
      padding: EdgeInsets.fromLTRB(2.h, 0, 2.h, 2.h),
      child: GestureDetector(
        onTap: () {
          final email = cubit.emailController.text.trim();
          if (email.isEmpty) {
            showSnackBar(context, 'Please enter your email address'.tr);
            return;
          }
          cubit.forgetpassword();
        },
        child: Container(
          height: 50.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isLoading
                ? appTheme.colorFF4D6A.withOpacity(0.6)
                : appTheme.colorFF4D6A,
            borderRadius: BorderRadius.circular(10.h),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: SpinKitFadingCircle(
                    color: Colors.white),
                )
              : Text(
                  'Send code'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyleHelper.instance.body12.copyWith(
                    height: 1.25,
                    color: appTheme.whiteCustom,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ),
      ),
    );
  }
}
