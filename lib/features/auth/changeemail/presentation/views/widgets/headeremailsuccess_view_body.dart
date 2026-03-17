// features/user/changeemail/presentation/views/widgets/headeremailsuccess_view_body.dart
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';

class HeaderemailsuccessViewBody extends StatelessWidget {
  const HeaderemailsuccessViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Your Email Changed!'.tr,
          style: TextStyleHelper.instance.headline25Bold.copyWith(
            color: appTheme.colorFF4D6A,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          'Your Email has been changed\nsuccessfully.'.tr,
          textAlign: TextAlign.center,
          style: TextStyleHelper.instance.title16.copyWith(
            color: appTheme.blackCustom,
          ),
        ),
      ],
    );
  }
}
