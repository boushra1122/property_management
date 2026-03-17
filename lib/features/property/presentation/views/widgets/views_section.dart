import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class ViewsSection extends StatelessWidget {
  const ViewsSection({super.key, required this.views, this.color});
  final String views;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          views,
          style: Styles.styleRegular14.copyWith(fontWeight: FontWeight.w600,color: color),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          softWrap: false,
        ),
        SizedBox(width: 5.h),
        Icon(FontAwesomeIcons.eye, size: 14.h,color: color,),
      ],
    );
  }
}
