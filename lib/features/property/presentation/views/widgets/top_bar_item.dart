import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class TopBarItem extends StatelessWidget {
  final String title;
  final bool isSelected;

  const TopBarItem({super.key, required this.title, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 7.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isSelected
              ? kListColor4
              : [Colors.transparent, Colors.transparent],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: Styles.styleRegular13.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
