// features/auth/changepassword/presentation/views/widgets/changepasswordbutton_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/changepassword/presentation/manager/cubit/changepassword_cubit.dart';

class ChangepasswordbuttonViewBody extends StatelessWidget {
  const ChangepasswordbuttonViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(2.h, 0, 2.h, 2.h),
      child: GestureDetector(
        onTap: () {
          final String newpassword = context
              .read<ChangepasswordCubit>()
              .newpassword
              .text
              .trim();

          final String confirmpassword = context
              .read<ChangepasswordCubit>()
              .confirmpasseord
              .text
              .trim();

          final String currentpassword = context
              .read<ChangepasswordCubit>()
              .currentpasseord
              .text
              .trim();

          if (newpassword.isEmpty ||
              confirmpassword.isEmpty ||
              currentpassword.isEmpty) {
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

          context.read<ChangepasswordCubit>().changepassword();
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
