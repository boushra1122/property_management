// Features/guide/presentation/views/widgets/scrollbartheme_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/guide/presentation/views/widgets/scrollbar_view_body.dart';

class ScrollbarthemeViewBody extends StatelessWidget {
  final String placeTitle;
  final String description;
  const ScrollbarthemeViewBody({
    super.key,
    required this.placeTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollbarTheme(
      data: ScrollbarThemeData(
        thumbColor: MaterialStateProperty.all(Colors.white),
        trackColor: MaterialStateProperty.all(Colors.white.withOpacity(0.2)),
        trackBorderColor: MaterialStateProperty.all(Colors.transparent),
        radius: Radius.circular(10.h),
        thickness: MaterialStateProperty.all(4.h),
      ),
      child: ScrollbarViewBody(
        placeTitle: placeTitle,
        description: description,
      ),
    );
  }
}
