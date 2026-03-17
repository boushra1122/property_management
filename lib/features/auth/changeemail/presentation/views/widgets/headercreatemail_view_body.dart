// features/user/changeemail/presentation/views/widgets/headercreatemail_view_body.dart
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';

class HeadercreatemailViewBody extends StatelessWidget {
  const HeadercreatemailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 80),
          child: Text(
            'Create new Email'.tr,
            style: TextStyleHelper.instance.headline25Bold.copyWith(
              color: appTheme.colorFF4D6A,
            ),
          ),
        ),
        Text(
          'Create a new Account with Your Email and current Password ,then go to the login page'.tr,
          style: TextStyleHelper.instance.title16.copyWith(
            color: appTheme.blackCustom,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
