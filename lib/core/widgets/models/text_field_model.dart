import 'package:flutter/material.dart';

class TextFieldModel {
  final String hintText;
  final IconData? icon;
  final bool? isPassword;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextEditingController? confirmAgainst;
  final void Function(String)? onFieldSubmitted;
  final void Function(String)? onChange;

  TextFieldModel({
    this.onChange,
    this.validator,
    this.onFieldSubmitted,
    this.confirmAgainst,
    this.controller,
    this.keyboardType,
    this.isPassword = false,
    required this.hintText,
    this.icon,
  });
}
