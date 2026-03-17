import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/upper_waves.dart';

class UpperWavesSectionLogin extends StatelessWidget {
  const UpperWavesSectionLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return UpperWaves(
      height: screenHeight * 0.18,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.075),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'Login Now'.tr,
              style: Styles.styleBold24.copyWith(
                color: Colors.white,
                shadows: [Shadow(color: darkGreen, blurRadius: 30)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
