import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/property_details_model.dart';

class PropertyAttributeRow extends StatelessWidget {
  final List<PropertyAttribute> attributes;

  const PropertyAttributeRow({super.key, required this.attributes});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: attributes.map((attribute) {
        if (attribute.type == "checkbox" &&
            attribute.value.toLowerCase() == "false") {
          return SizedBox.shrink();
        }
        Widget valueWidget;
        if (attribute.type == "checkbox") {
          valueWidget = Icon(
            FontAwesomeIcons.check,
            color: lightGreen,
            size: 20.h,
          );
        } else {
          valueWidget = Text(attribute.value, style: Styles.styleRegular14);
        }
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.h),
          child: Column(
            children: [
              Table(
                columnWidths: {
                  0: FixedColumnWidth(210.h),
                  1: FixedColumnWidth(20.h),
                  2: FlexColumnWidth(),
                },
                children: [
                  TableRow(
                    children: [
                      Text(attribute.name, style: Styles.styleRegular14),
                      Text(':', style: Styles.styleRegular16),
                      valueWidget,
                    ],
                  ),
                ],
              ),
              Divider(height: 30.h, color: lightGreen),
            ],
          ),
        );
      }).toList(),
    );
  }
}
