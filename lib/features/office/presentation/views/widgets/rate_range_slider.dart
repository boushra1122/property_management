import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class RateRangeSlider extends StatelessWidget {
  final double minValue;
  final double maxValue;
  final Function(double, double) onChanged;

  const RateRangeSlider({
    required this.minValue,
    required this.maxValue,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Rating between $minValue and $maxValue",
          style: Styles.styleMedium16,
        ),
        RangeSlider(
          min: 0,
          max: 5,
          divisions: 10,
          activeColor: lightGreen,
          values: RangeValues(minValue, maxValue),
          onChanged: (values) => onChanged(values.start, values.end),
        ),
      ],
    );
  }
}
