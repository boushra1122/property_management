import 'package:flutter/material.dart';

class CardPlanetModel {
  final String title;
  final String subTitle;
  final ImageProvider image;
  final Color backgroundColor;
  final Color titleColor;
  final Color subTitleColor;
  final Widget? background;

  const CardPlanetModel({
    required this.title,
    required this.subTitle,
    required this.image,
    required this.backgroundColor,
    required this.titleColor,
    required this.subTitleColor,
    this.background,
  });
}
