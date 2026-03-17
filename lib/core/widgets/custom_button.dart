import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonModel, this.fontSize,
  });

  final ButtonModel buttonModel;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(25.h),
      child: InkWell(
        onTap: buttonModel.onTap,
        child: Container(
          padding: EdgeInsets.all(8.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: buttonModel.color),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              buttonModel.text,
              style: Styles.styleBold17.copyWith(
                color: Colors.white,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
