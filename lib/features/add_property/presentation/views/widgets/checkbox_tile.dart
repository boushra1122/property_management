import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class CheckboxTile extends StatefulWidget {
  final String title;
  final bool? value;
  final void Function(bool)? onChanged;

  const CheckboxTile({
    super.key,
    required this.title,
    this.onChanged,
    this.value,
  });

  @override
  State<CheckboxTile> createState() => _CheckboxTileState();
}

class _CheckboxTileState extends State<CheckboxTile> {
  late bool checked;

  @override
  void initState() {
    super.initState();
    checked = widget.value ?? false;
  }

  @override
  void didUpdateWidget(covariant CheckboxTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      setState(() {
        checked = widget.value ?? false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      activeColor: lightGreen,
      title: Text(widget.title, style: Styles.styleMedium16),
      value: checked,
      onChanged: (val) {
        setState(() => checked = val ?? false);
        widget.onChanged?.call(checked);
      },
    );
  }
}
