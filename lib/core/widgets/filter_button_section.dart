import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/models/button_model.dart';
import 'package:property_management/core/widgets/custom_button.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class FilterButtonSection extends StatelessWidget {
  final VoidCallback onPressed;

  const FilterButtonSection({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      fontSize: 20.h,
      buttonModel: ButtonModel(
        text: 'Filter',
        color: kListColor2,
        onTap: onPressed,
      ),
    );
  }
}
