// features/auth/changeemail/presentation/views/widgets/forgetcurrentpassword_view_body.dart
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/auth/changepassword/presentation/views/forgetpassword_view.dart';

class ForgetcurrentpasswordViewBody extends StatelessWidget {
  const ForgetcurrentpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Forget Current password?'.tr,
          style: TextStyleHelper.instance.body12.copyWith(
            color: appTheme.green255,
            fontWeight: FontWeight.w700,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ForgetpasswordView()),
            );
          },
          child: Text(
            'Creat new password'.tr,
            style: TextStyleHelper.instance.body12.copyWith(
              color: appTheme.colorFF4D6A,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
