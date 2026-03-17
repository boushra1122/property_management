import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_text_field.dart';
import 'package:property_management/core/widgets/models/text_field_model.dart';
import 'package:property_management/core1/utils/size_utils.dart';

class SearchSection extends StatelessWidget {
  const SearchSection({
    super.key,
    required this.onSearch,
    required this.horizontal,
    required this.vertical,
    this.onPressed,
    this.controller,
  });
  final TextEditingController? controller;
  final void Function()? onPressed;
  final void Function(String query) onSearch;
  final double horizontal, vertical;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: Row(
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 38.h, maxHeight: 43.h),
              child: CustomTextField(
                textFieldModel: TextFieldModel(
                  controller: controller,
                  hintText: 'Search .....',
                  icon: FontAwesomeIcons.searchengin,
                  onFieldSubmitted: (value) {
                    onSearch(value.trim());
                  },
                ),
              ),
            ),
          ),
          SizedBox(width: 5.h),
          Column(mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(height: 2.h),
              IconButton(
                onPressed: onPressed,
                icon: Icon(
                  FontAwesomeIcons.filter,
                  size: 25.h,
                  color: lightGreen,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Text('Filter', style: Styles.styleBold10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
