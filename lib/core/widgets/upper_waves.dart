import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/custom_wave_clipper.dart';

class UpperWaves extends StatelessWidget {
  const UpperWaves({super.key, required this.height, required this.child});
  final double height;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipPath(
          clipper: CustomWaveClipper(),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: kListColor2).withOpacity(0.7),
            ),
          ),
        ),
        ClipPath(
          clipper: CustomWaveClipper1(),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: kListColor2).withOpacity(0.6),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
