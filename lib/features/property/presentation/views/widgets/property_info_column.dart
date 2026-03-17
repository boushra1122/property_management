import 'package:flutter/material.dart';
import 'package:property_management/core/functions/format_text.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';
import 'package:property_management/features/property/data/models/property_details_model.dart';
import 'package:property_management/features/property/presentation/views/widgets/views_section.dart';

class PropertyInfoColumn extends StatelessWidget {
  const PropertyInfoColumn({super.key, required this.property});

  final PropertyDetailsModel property;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(property.propertyTypeName, style: Styles.styleBold20),
              Text(' ,${property.area} m²', style: Styles.styleRegular16),
              Spacer(),
              ViewsSection(views: property.views.toString()),
            ],
          ),
          SizedBox(height: 16.h),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return OfficeDetailsPage(id: property.officeId);
                  },
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 27.h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: NetworkImageWidget(imageurl: property.officeImage),
                  ),
                ),
                SizedBox(width: 10.h),
                Expanded(
                  child: Text(
                    property.officeName,
                    style: Styles.styleRegular20,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 25.h),
          Text(
            '${property.price} ${property.currency}',
            style: Styles.styleRegular20.copyWith(color: red),
          ),
          ExpansionTile(
            minTileHeight: MediaQuery.of(context).size.height * 0.001,
            iconColor: lightGreen,
            tilePadding: EdgeInsets.zero,
            title: Text(
              'Commission ',
              style: Styles.styleRegular14.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Type : ${property.commissionType}',
                      style: Styles.styleRegular14,
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      'Value : ${property.value}',
                      style: Styles.styleRegular14,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          ExpansionTile(
            minTileHeight: MediaQuery.of(context).size.height * 0.001,
            iconColor: lightGreen,
            tilePadding: EdgeInsets.zero,
            title: Text(
              'Location',
              style: Styles.styleRegular14.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        // Navigator.push(context, MaterialPageRoute(builder: (context) {
                        //   return خلي يروح على صفحة دليل المدن  عن طريق id المدينة
                        // },));
                      },
                      child: Text(
                        '${property.cityState}  ${property.cityName}',
                        style: Styles.styleRegular16,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(property.street, style: Styles.styleRegular16),
                  ],
                ),
              ),
            ],
          ),
          if (property.description != null)
            Column(
              children: [
                SizedBox(height: 10.h),
                ExpansionTile(
                  minTileHeight: MediaQuery.of(context).size.height * 0.001,
                  iconColor: lightGreen,
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                    'Description ',
                    style: Styles.styleRegular14.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        formatText(property.description!),
                        style: Styles.styleRegular14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}
