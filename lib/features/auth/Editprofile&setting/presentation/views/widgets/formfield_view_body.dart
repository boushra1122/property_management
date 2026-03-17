// features/user/Editprofile&setting/presentation/views/widgets/formfield_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/core1/widgets/custom_text_input.dart';

class FormFieldViewBody extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const FormFieldViewBody({
    super.key,
    required this.label,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,

          style: TextStyleHelper.instance.body12.copyWith(height: 1.25),
        ),
        SizedBox(height: 4.h),
        CustomTextInput(
          controller: controller,
          height: 40.h,
          borderColor: appTheme.green133,
          focusColor: appTheme.green133,
          fontSize: 12.fSize,
        ),
      ],
    );
  }
}
