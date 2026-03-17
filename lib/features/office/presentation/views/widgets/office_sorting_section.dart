import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';

class OfficeSortingSection extends StatelessWidget {
  final Function(String) onSortColumnChanged;
  final Function(String) onSortDirectionChanged;

  const OfficeSortingSection({
    required this.onSortColumnChanged,
    required this.onSortDirectionChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SelectDropdown(
            items: kListOfficeFilterColumn,
            title: r'rate\name',
            onChanged: onSortColumnChanged,
          ),
        ),
        Expanded(
          child: SelectDropdown(
            items: kListFilterSorting,
            title: r'asc\desc',
            onChanged: onSortDirectionChanged,
          ),
        ),
      ],
    );
  }
}
