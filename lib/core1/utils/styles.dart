// Core/utils/styles.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Headline Styles
  // Medium-large text styles for section headers

  TextStyle get headline25Bold => TextStyle(
    fontSize: 25.fSize,
    fontWeight: FontWeight.bold,
    color: appTheme.colorFF4C5B,
  );

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title22BoldInter => TextStyle(
    fontSize: 22.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Inter',
    color: appTheme.colorFF4C5B,
  );

  TextStyle get title20RegularRoboto => TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Roboto',
  );

  TextStyle get title18MediumPoppins => TextStyle(
    fontSize: 18.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Poppins',
    color: appTheme.colorFFB5B5,
  );

  TextStyle get title16 => TextStyle(
    fontSize: 16.fSize,
    fontWeight: FontWeight.w500,
    color: appTheme.colorFF4C5B,
  );

  TextStyle get title18BoldPoppins => TextStyle(
    fontSize: 18.fSize,
    fontWeight: FontWeight.bold,
    fontFamily: 'Poppins',
  );

  TextStyle get title20Bold => TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.bold,
    color: appTheme.whiteCustom,
  );

  TextStyle get body12 =>
      TextStyle(fontSize: 12.fSize, color: appTheme.blackCustom);

  TextStyle get textStyle6 => TextStyle();

  TextStyle get bodyTextBold => TextStyle(fontWeight: FontWeight.bold);

  TextStyle get bodyTextSemiBoldMontserrat =>
      TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Montserrat');
}
