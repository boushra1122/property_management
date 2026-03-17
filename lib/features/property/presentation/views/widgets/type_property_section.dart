import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class TypePropertySection extends StatelessWidget {
  const TypePropertySection({
    super.key,
    required this.title,
  });

  final String title;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(23.h),
        bottomRight: Radius.circular(23.h),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 5.h),
        decoration: BoxDecoration(gradient: LinearGradient(colors: kListColor)),
        child: FittedBox(
          child: Text(
            title,
            style: Styles.styleBold17.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
