// Features/guide/presentation/views/widgets/textfieldsearch_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class TextfieldsearchViewBody extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const TextfieldsearchViewBody({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: 12.h),
        child: Theme(
          data: Theme.of(context).copyWith(
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: lightGreen,
              selectionColor: lightGreen.withOpacity(0.35),
              selectionHandleColor: lightGreen,
            ),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Search ...',
              hintStyle: Styles.styleRegular16,
              border: UnderlineInputBorder(),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: appTheme.green900, width: 3),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: appTheme.greyCustom, width: 2),
              ),
            ),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }
}
