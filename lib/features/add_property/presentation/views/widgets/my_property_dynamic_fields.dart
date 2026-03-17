import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';

class MyPropertyDynamicFields extends StatelessWidget {
  final List<PropertyAttribute> attributes;

  const MyPropertyDynamicFields({super.key, required this.attributes});

  @override
  Widget build(BuildContext context) {
    if (attributes.isEmpty) return const SizedBox();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: attributes.map((attr) {
          switch (attr.type) {
            case 'select':
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(attr.name, style: Styles.styleBold16),
                subtitle: Text(attr.value, style: Styles.styleRegular16),
              );
            case 'number':
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(attr.name, style: Styles.styleBold16),
                subtitle: Text(
                  attr.value.toString(),
                  style: Styles.styleRegular16,
                ),
              );
            case 'text': // text or other
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(attr.name, style: Styles.styleBold16),
                subtitle: Text(attr.value, style: Styles.styleRegular16),
              );
            case 'checkbox':
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(attr.name, style: Styles.styleSemiBold16),
                    Container(
                      height: 20.h,
                      width: 20.h,
                      color: attr.value.toLowerCase() == 'false'
                          ? red
                          : lightGreen,
                      child: Icon(
                        attr.value.toLowerCase() == 'false'
                            ? FontAwesomeIcons.xmark
                            : FontAwesomeIcons.check,
                        color: Colors.white,
                        size: 17,
                      ),
                    ),
                  ],
                ),
              );
            default: // text or other
              return Text('Unsupported attribute type');
          }
        }).toList(),
      ),
    );
  }
}
