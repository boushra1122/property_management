import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CityItem extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  const CityItem({super.key, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(right: 8.h,top: 8.h,bottom: 8.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 8.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: kListColor4),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(name, style: Styles.styleMedium16.copyWith(color: darkGreen)),
        ),
      ),
    );
  }
}
