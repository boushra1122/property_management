// core1/widgets/custom_text_input.dart

import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class CustomTextInput extends StatelessWidget {
  const CustomTextInput({
    super.key,
    required this.controller,
    this.hintText,
    this.hintTextColor,
    this.height,
    this.borderColor,
    this.focusColor,
    this.fontSize,
    this.onChanged,
    this.enabled,
    this.maxLines,
    this.keyboardType,
    this.textColor,
    this.fillColor,
    this.borderRadius,
    this.borderWidth,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final String? hintText;
  final Color? hintTextColor;
  final double? height;
  final Color? borderColor;
  final Color? focusColor;
  final double? fontSize;
  final Function(String)? onChanged;
  final bool? enabled;
  final int? maxLines;
  final Color? textColor;
  final Color? fillColor;
  final TextInputType? keyboardType;
  final double? borderRadius;
  final double? borderWidth;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final double radius = borderRadius ?? 10.h;
    final double bWidth = borderWidth ?? 1.h;
    final Color effectiveBorderColor = borderColor ?? appTheme.blackCustom;
    final Color effectiveFocusColor = focusColor ?? appTheme.green900;
    final Color effectiveFillColor = fillColor ?? appTheme.whiteCustom;
    final Color effectiveTextColor = textColor ?? appTheme.blackCustom;
    final Color effectiveHintTextColor = hintTextColor ?? appTheme.greyCustom;
    final double effectiveFontSize = fontSize ?? 14.0;

    bool isObscured = obscureText;

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          height: height ?? 33.h,
          alignment: Alignment.center,
          child: TextFormField(
            controller: controller,
            enabled: enabled ?? true,
            maxLines: maxLines ?? 1,
            onChanged: onChanged,
            keyboardType: keyboardType ?? TextInputType.text,
            textAlignVertical: TextAlignVertical.center,
            textAlign: TextAlign.start,
            obscureText: isObscured,
            style: TextStyleHelper.instance.bodyTextBold.copyWith(
              color: effectiveTextColor,
              fontWeight: FontWeight.w500,
              fontSize: effectiveFontSize,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyleHelper.instance.bodyTextBold.copyWith(
                color: effectiveHintTextColor,
                fontWeight: FontWeight.w500,
                fontSize: effectiveFontSize,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.h,
                vertical: 24.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: effectiveBorderColor,
                  width: bWidth,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: effectiveBorderColor,
                  width: bWidth,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(
                  color: effectiveFocusColor,
                  width: bWidth * 2,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(color: appTheme.grey300, width: bWidth),
              ),
              filled: true,
              fillColor: effectiveFillColor,
              suffixIcon: obscureText
                  ? IconButton(
                      icon: Icon(
                        isObscured ? Icons.visibility_off : Icons.visibility,
                        color: appTheme.green255,
                      ),
                      onPressed: () {
                        setState(() {
                          isObscured = !isObscured;
                        });
                      },
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
