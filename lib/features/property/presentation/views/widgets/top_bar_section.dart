import 'package:flutter/material.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_content.dart';
import 'package:property_management/features/property/presentation/views/widgets/top_bar_tabs.dart';

class TopBarSection extends StatelessWidget {
  const TopBarSection({
    super.key,
    this.initialIndex = 0,
    required this.propertyTypes,
  });

  final int initialIndex;
  final List<PropertyTypeModel> propertyTypes;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TopBarTabs(initialIndex: initialIndex, propertyTypes: propertyTypes),
        const Expanded(child: PropertyContent()),
      ],
    );
  }
}
