import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class MediaPickerButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final IconData? icon;

  const MediaPickerButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon ?? FontAwesomeIcons.camera,
        size: 25.h,
        color: lightGreen,
      ),
      label: Text(label, style: Styles.styleSemiBold18),
      style: ElevatedButton.styleFrom(
        elevation: 4,
        backgroundColor: Colors.white,
        shadowColor: shadowColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: darkGreen),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
