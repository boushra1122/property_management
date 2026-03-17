import 'package:flutter/material.dart';

class ButtonModel {
  final void Function()? onTap;
  final String text;
  final List<Color> color;

  ButtonModel({this.onTap, required this.text, required this.color});
}
