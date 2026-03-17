// Core/widgets/custom_otp_input.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';

class CustomOTPInput extends StatefulWidget {
  const CustomOTPInput({
    super.key,
    required this.controller,
    this.onChanged,
    this.focusNode,
    this.index,
    this.width,
    this.height,
    this.borderColor,
    this.focusBorderColor,
    this.textColor,
    this.fontSize,
    this.hasError,
    this.errorBorderColor,
    this.backgroundColor,
    this.focusBackgroundColor,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
  final int? index;
  final double? width;
  final double? height;
  final Color? borderColor;
  final Color? focusBorderColor;
  final Color? textColor;
  final double? fontSize;
  final bool? hasError;
  final Color? errorBorderColor;
  final Color? backgroundColor;
  final Color? focusBackgroundColor;
  final TextInputType? keyboardType;

  @override
  State<CustomOTPInput> createState() => _CustomOTPInputState();
}

class _CustomOTPInputState extends State<CustomOTPInput> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  Color _getBorderColor() {
    if (widget.hasError == true) {
      return widget.errorBorderColor ?? appTheme.redCustom;
    }
    if (_isFocused) {
      return widget.focusBorderColor ?? appTheme.colorFF2743;
    }
    return widget.borderColor ?? appTheme.colorFF2743;
  }

  Color _getBackgroundColor() {
    if (_isFocused) {
      return widget.focusBackgroundColor ?? appTheme.colorFFF0F7;
    }
    return widget.backgroundColor ?? appTheme.transparentCustom;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? 50.h,
      height: widget.height ?? 50.h,
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        border: Border(
          bottom: BorderSide(color: _getBorderColor(), width: 2.h),
        ),
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: widget.keyboardType,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
        style: TextStyleHelper.instance.bodyTextSemiBoldMontserrat.copyWith(
          color: widget.textColor ?? appTheme.colorFF4C5B,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          counterText: '',
          contentPadding: EdgeInsets.zero,
          hintText: '',
        ),
        onChanged: (value) {
          if (widget.onChanged != null) {
            widget.onChanged!(value);
          }
        },
        buildCounter:
            (
              context, {
              required currentLength,
              required isFocused,
              maxLength,
            }) => null,
      ),
    );
  }
}
