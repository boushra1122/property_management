import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/upper_waves.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required this.title,
    required this.height,
    required this.topPadding,
    this.titleSize,
  });
  final double? titleSize;
  final String title;
  final double height;
  final double topPadding;
  @override
  Widget build(BuildContext context) {
    return UpperWaves(
      height: MediaQuery.of(context).size.height * height,
      child: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: Center(
          child: FittedBox(
            child: Text(
              title,
              style: Styles.styleBold24.copyWith(
                color: Colors.white,
                fontSize: titleSize,
                shadows: [Shadow(color: darkGreen, blurRadius: 30)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
