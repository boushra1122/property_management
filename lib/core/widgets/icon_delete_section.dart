import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class IconDeleteSection extends StatelessWidget {
  const IconDeleteSection({
    super.key,
    required this.onPressed,
    required this.text,
  });
  final void Function() onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.black54,
      radius: 16.h,
      child: Tooltip(
        message: text,
        textStyle: Styles.styleBold10.copyWith(color: Colors.white),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(8.h),
        ),
        preferBelow: false,
        verticalOffset: 30.h,
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(FontAwesomeIcons.xmark, size: 20.h, color: Colors.white),
        ),
      ),
    );
  }
}
