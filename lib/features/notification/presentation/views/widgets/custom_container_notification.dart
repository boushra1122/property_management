import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CustomContainerNotification extends StatelessWidget {
  const CustomContainerNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:EdgeInsets.only(left: 25.h, top: 10.h, bottom: 10.h, right: 25.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: shadowColor!,
            offset: const Offset(3, 5),
          ),
        ],
      ),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AL-Ward Office ',
            style: Styles.styleMedium16,
          ),
          Text(
            'added an element to his story',
            style: Styles.styleRegular14,
          ),
        ],
      ),
    );
  }
}
