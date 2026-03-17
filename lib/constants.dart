// constants.dart
import 'package:flutter/material.dart';
import 'package:property_management/cache/cache_healper.dart';

LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

class ThemeHelper {
  // نجيب الثيم من CacheHelper مباشرة
  final String _appTheme = CacheHelper.getThemeData();

  final Map<String, LightCodeColors> _supportedCustomColors = {
    'lightCode': LightCodeColors(),
  };

  final Map<String, ColorScheme> _supportedColorSchemes = {
    'lightCode': ColorSchemes.lightCodeColorScheme,
  };

  LightCodeColors _getThemeColors() {
    return _supportedCustomColors[_appTheme] ?? LightCodeColors();
  }

  ThemeData _getThemeData() {
    final colorScheme =
        _supportedColorSchemes[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  LightCodeColors themeColor() => _getThemeColors();

  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

class LightCodeColors {
  Color get black => const Color(0xFF1E1E1E);
  Color get white => const Color(0xFFFFFFFF);
  Color get gray50 => const Color(0xFFF9FAFB);
  Color get gray300 => const Color(0xFFD1D5DB);
  Color get green255 => const Color.fromARGB(255, 101, 142, 87);
  Color get green133 => const Color.fromARGB(255, 15, 133, 58);

  Color get whiteCustom => Colors.white;
  Color get green900 => Colors.green.shade900;
  Color get blackCustom => Colors.black;
  Color get transparentCustom => Colors.transparent;
  Color get greyCustom => Colors.grey;
  Color get redCustom => Colors.red;

  Color get colorFFC5C5 => const Color(0xFFC5C5C5);
  Color get colorFF4D6A => const Color.fromARGB(255, 1, 70, 35);
  Color get colorFF4C5B => const Color(0xFF4C5B61);
  Color get colorFFB5B5 => const Color(0xFFB5B5B5);
  Color get colorFFF9FA => const Color(0xFFF9FAFB);
  Color get colorFFEAEA => const Color(0xFFEAEAEA);
  Color get color1A0000 => const Color(0x1A000000);
  Color get colorFF2743 => const Color.fromARGB(255, 15, 133, 58);
  Color get colorFFF0F7 => const Color(0xFFF0F7FF);
  Color get colorFFFF8C => const Color(0xFFFF8C4C);

  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
  Color get grey300 => Colors.grey.shade300;
  Color get grey800 => Colors.grey.shade800;
}
