import 'package:flutter/material.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/custom_radio_tile.dart';

class RadioTileSelectSection extends StatelessWidget {
  final String value1, value2;
  final String? groupValue;
  final Function(String?) onChanged;

  const RadioTileSelectSection({
    super.key,
    required this.value1,
    required this.value2,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CustomRadioTile(
          value: value1,
          groupValue: groupValue,
          onChanged: onChanged,
        ),
        CustomRadioTile(
          value: value2,
          groupValue: groupValue,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
