import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class SelectDropdown extends StatefulWidget {
  final Function(String)? onChanged;
  final List<String> items;
  final String title;
  final bool isLoading;

  const SelectDropdown({
    super.key,
    required this.items,
    required this.title,
    this.isLoading = false,
    this.onChanged,
  });

  @override
  State<SelectDropdown> createState() => _SelectDropdownState();
}

class _SelectDropdownState extends State<SelectDropdown> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Icon(FontAwesomeIcons.bars, size: 16.h, color: Colors.black),
            SizedBox(width: 16.h),
            Expanded(
              child: Text(
                selectedValue ?? widget.title,
                style: Styles.styleRegular16,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        items: widget.isLoading
            ? [
                DropdownMenuItem<String>(
                  enabled: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: SizedBox(
                        height: 20.h,
                        width: 20.h,
                        child: SpinKitFadingCircle(color: lightGreen),
                      ),
                    ),
                  ),
                ),
              ]
            : [
                ...widget.items.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item, style: Styles.styleMedium16),
                  );
                }),
              ],
        value: selectedValue,
        onChanged: widget.isLoading
            ? null
            : (value) {
                {
                  setState(() {
                    selectedValue = value;
                  });
                  if (value != null && widget.onChanged != null) {
                    widget.onChanged!(value);
                  }
                }
              },
        buttonStyleData: ButtonStyleData(
          padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 14.h),
          elevation: 6,
        ),
        iconStyleData: IconStyleData(
          icon: Icon(FontAwesomeIcons.angleRight),
          iconSize: 16.h,
          iconEnabledColor: Colors.black,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: MediaQuery.of(context).size.height * 0.23,
          width: MediaQuery.of(context).size.width * 0.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
