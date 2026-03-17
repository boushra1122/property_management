import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/property/presentation/views/widgets/custom_input_number.dart';

class RowInFilterSection extends StatelessWidget {
  const RowInFilterSection({
    super.key,
    required this.title,
    this.minInitial,
    this.maxInitial,
    this.onMinChanged,
    this.onMaxChanged,
  });
  final String title;
  final void Function(String)? onMinChanged, onMaxChanged;

  final String? minInitial;
  final String? maxInitial;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          'min $title :',
          style: Styles.styleMedium16.copyWith(fontSize: 14, color: darkGreen),
        ),
        CustomInputNumber(onChanged: onMinChanged, initialValue: minInitial),
        Text(
          'max $title :',
          style: Styles.styleMedium16.copyWith(fontSize: 14, color: darkGreen),
        ),
        CustomInputNumber(onChanged: onMaxChanged, initialValue: maxInitial),
      ],
    );
  }
}
