import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/property_type_model.dart';
import 'package:property_management/features/property/presentation/views/property_page.dart';

class ListViewHomePropertyTypeSection extends StatelessWidget {
  const ListViewHomePropertyTypeSection({super.key, required this.types});
  final List<List<PropertyTypeModel>> types;
  @override
  Widget build(BuildContext context) {
    final itemWidth = MediaQuery.of(context).size.width * 0.3;
    final itemHeight = MediaQuery.of(context).size.height * 0.15;
    final flattenedTypes = types.expand((list) => list).toList();
    return Container(
      color: shadowColor!.withOpacity(0.05),
      height: itemHeight + 10.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: flattenedTypes.length,
        itemBuilder: (context, index) {
          final type = flattenedTypes[index];
          return InkWell(
            onTap: () {
              final flattenedTypes = types.expand((list) => list).toList();
              final selectedIndex = flattenedTypes.indexOf(type);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      PropertyPage(initialTabIndex: selectedIndex + 1),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.only(left: 20.h, top: 10.h, bottom: 10.h),
              padding: EdgeInsets.all(3.h),
              height: itemHeight,
              width: itemWidth,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: lightGreen),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: darkGreen),
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: kListColor2),
                    ),
                    height: 60.h,
                    child: Padding(
                      padding: EdgeInsets.all(20.h),
                      child: Icon(
                        propertyTypeIcons[type.name],
                        color: Colors.white,
                        shadows: [Shadow(color: darkGreen, blurRadius: 20)],
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    type.name,
                    style: Styles.styleRegular13,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
