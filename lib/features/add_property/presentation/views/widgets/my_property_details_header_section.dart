import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core/widgets/header_section.dart';

class MyPropertyDetailsHeaderSection extends StatelessWidget {
  const MyPropertyDetailsHeaderSection({super.key, this.icon, this.onPressed});
  final IconData? icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        HeaderSection(
          titleSize: 20.h,
          height: 0.12.h,
          topPadding: 10.h,
          title: '',
        ),
        Positioned(
          top: 20.h,
          left: 10.h,
          child: IconButton(
            icon: Icon(
              icon ?? FontAwesomeIcons.pencil,
              color: Colors.white,
              size: 25.h,
              shadows: [Shadow(color: darkGreen, blurRadius: 30)],
            ),
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
