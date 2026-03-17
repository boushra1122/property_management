import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_details_property_item_list_view.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';

class OfficeDetailsPropertyItem extends StatelessWidget {
  const OfficeDetailsPropertyItem({super.key, required this.property});
  final PropertiesModel property;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.only(left: 5.h),
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: kListColor4),
            borderRadius: BorderRadius.only(topRight: Radius.circular(40)),
          ),
          child: Text(
            DateFormat(
              'yyyy-MM-dd   HH:mm',
            ).format(DateTime.parse(property.createdAt)),
            style: Styles.styleRegular14.copyWith(color: lightGreen),
          ),
        ),
        Container(
          padding: EdgeInsets.only(left: 6.h, bottom: 5.h),
          height: MediaQuery.sizeOf(context).height * 0.34,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: shadowColor!,
                offset: const Offset(4, 6),
                blurRadius: 5,
              ),
            ],
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40)),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(property.propertyTypeName, style: Styles.styleBold17),
                  Text(
                    property.procedureType,
                    style: Styles.styleRegular14.copyWith(color: darkGreen),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  // Navigator.push(context, MaterialPageRoute(builder: (context) {
                  //   return ;//روح على دليل المدينة عن طريق ال id
                  // },));
                },
                child: Text(
                  '${property.cityState}  ${property.cityName}',
                  style: Styles.styleRegular14,
                ),
              ),
              Text(
                '${property.price.toString()} ${property.currency}',
                style: Styles.styleRegular14.copyWith(color: red),
              ),
              OfficeDetailsPropertyItemListView(images: property.images),
            ],
          ),
        ),
      ],
    );
  }
}
