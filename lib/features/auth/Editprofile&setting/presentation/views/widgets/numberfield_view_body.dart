// features/user/Editprofile&setting/presentation/views/widgets/numberfield_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class NumberfieldViewBody extends StatelessWidget {
  final TextEditingController controller;
  const NumberfieldViewBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: TextStyleHelper.instance.body12.copyWith(height: 1.25),
        ),
        SizedBox(height: 4.h),
        Container(
          height: 40.h,
          decoration: BoxDecoration(
            border: Border.all(color: appTheme.green133),
            borderRadius: BorderRadius.circular(10.h),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.h),
                decoration: BoxDecoration(
                  border: Border(right: BorderSide(color: appTheme.green133)),
                ),
                child: Center(
                  child: Text(
                    '+963',
                    style: TextStyleHelper.instance.body12.copyWith(
                      height: 1.25,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  textAlignVertical: TextAlignVertical.center,
                  style: TextStyleHelper.instance.body12.copyWith(
                    height: 1.25,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.h),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
