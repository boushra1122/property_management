// features/auth/changepassword/presentation/views/widgets/resetpassword_view_body.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/forgetpassword_cubit.dart';

class ResetpasswordViewBody extends StatelessWidget {
  const ResetpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(2.h, 0, 2.h, 2.h),
      child: GestureDetector(
        onTap: () {
          final String newpassword = context
              .read<ForgetpasswordCubit>()
              .newpassword
              .text
              .trim();

          final String confirmpassword = context
              .read<ForgetpasswordCubit>()
              .confirmpasseord
              .text
              .trim();

          final String otpcode = context
              .read<ForgetpasswordCubit>()
              .otpcode
              .text
              .trim();

          // التحقق من كلمة المرور
          if (newpassword.isEmpty || confirmpassword.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('Please fill in both password fields'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          if (newpassword != confirmpassword) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('Passwords do not match'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          // التحقق من OTP
          if (otpcode.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('Please enter the OTP code'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          if (otpcode.length != 5) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('OTP must be exactly 5 digits'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          // إذا كل الشروط صحيحة
          context.read<ForgetpasswordCubit>().resetpassword();
        },
        child: Container(
          height: 50.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: appTheme.colorFF4D6A,
            borderRadius: BorderRadius.circular(10.h),
          ),
          child: Text(
            'Reset Password'.tr,
            textAlign: TextAlign.center,
            style: TextStyleHelper.instance.title18BoldPoppins.copyWith(
              height: 1.25,
              color: appTheme.whiteCustom,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
