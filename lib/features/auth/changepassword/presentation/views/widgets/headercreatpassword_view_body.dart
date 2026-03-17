// features/user/changepassword/presentation/views/widgets/headercreatpassword_view_body.dart
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';

class HeadercreatpasswordViewBody extends StatelessWidget {
  const HeadercreatpasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 40),
          child: Text(
            'Create new password'.tr,
            style: TextStyleHelper.instance.headline25Bold.copyWith(
              color: appTheme.colorFF4D6A,
            ),
          ),
        ),
        Text(
          'Your new password must be unique from those previously used.'.tr,
          style: TextStyleHelper.instance.title16.copyWith(
            color: appTheme.blackCustom,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
