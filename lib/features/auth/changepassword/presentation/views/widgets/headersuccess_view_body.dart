// features/user/changepassword/presentation/views/widgets/headersuccess_view_body.dart
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';

class HeadersuccessViewBody extends StatelessWidget {
  const HeadersuccessViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Password Changed!'.tr,
          style: TextStyleHelper.instance.headline25Bold.copyWith(
            color: appTheme.colorFF4D6A,
          ),
        ),

        const SizedBox(height: 16),
        // النص الوصفي
        Text(
          'Your password has been changed\nsuccessfully.'.tr,
          textAlign: TextAlign.center,
          style: TextStyleHelper.instance.title16.copyWith(
            color: appTheme.blackCustom,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
