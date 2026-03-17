import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';

class CustomCheckboxListTile extends StatelessWidget {
  const CustomCheckboxListTile({
    super.key,
    required this.text,
    required this.textStyle,
    required this.value,
    required this.onChanged,
  });

  final String text;
  final TextStyle textStyle;
  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      activeColor: lightGreen,
      title: FittedBox(
        alignment: Alignment.centerLeft,
        fit: BoxFit.scaleDown,
        child: Text(text, style: textStyle),
      ),
      value: value,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}
