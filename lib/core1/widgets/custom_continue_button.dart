// core1/widgets/custom_continue_button.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CustomContinueButton extends StatelessWidget {
  const CustomContinueButton({
    super.key,
    this.text,
    this.onPressed,
    this.textColor,
    this.borderRadius,
    this.isEnabled,
  });

  /// The text to display on the button
  final String? text;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Color of the button text
  final Color? textColor;

  /// Border radius of the button
  final double? borderRadius;

  /// Whether the button is enabled or disabled
  final bool? isEnabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200.h,
      height: 40.h,
      child: ElevatedButton(
        onPressed: (isEnabled ?? true) ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              Colors.transparent, // مهم لجعل اللون من الـ Container
          shadowColor: Colors.transparent, // منع شادو الـ ElevatedButton
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 30.h),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: kListColor),
            borderRadius: BorderRadius.circular(borderRadius ?? 30.h),
          ),
          alignment: Alignment.center,
          child: Text(
            text ?? 'Continue',
            style: Styles.styleBold20.copyWith(
              color: textColor ?? appTheme.whiteCustom,
              height: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
