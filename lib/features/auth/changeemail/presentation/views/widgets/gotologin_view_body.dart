// features/auth/changeemail/presentation/views/widgets/gotologin_view_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/changeemail/presentation/manager/cubit/changeemail_cubit.dart';

class GotologinViewBody extends StatelessWidget {
  const GotologinViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChangeemailCubit>();
    return Padding(
      padding: EdgeInsets.fromLTRB(2.h, 0, 2.h, 2.h),
      child: GestureDetector(
        onTap: () {
          final newemail = cubit.newEmail.text.trim();
          final currentpassword = cubit.currentpassword.text.trim();
          if (newemail.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('Please enter your email address'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          } else if (currentpassword.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text('Please enter your currentpassword'.tr),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }
          cubit.changeemail();
        },
        child: Container(
          height: 50.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: appTheme.colorFF4D6A,
            borderRadius: BorderRadius.circular(10.h),
          ),
          child: Text(
            'Update Your Email'.tr,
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
