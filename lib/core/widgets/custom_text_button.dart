import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    this.onPressed,
    required this.textColor,
  });
  final String text;
  final Color textColor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: Styles.styleSemiBold18.copyWith(
          color: textColor,
          decorationThickness: 2,
        ),
      ),
    );
  }
}
