import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/data/models/properties_reels_model.dart';
import 'package:property_management/features/property/presentation/views/property_details_page.dart';
import 'package:property_management/features/property/presentation/views/widgets/views_section.dart';

class ReelItemInfoSection extends StatelessWidget {
  const ReelItemInfoSection({super.key, required this.reel});
  final PropertiesReelsModel reel;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(8.h),
        color: Colors.black.withOpacity(0.5),
        child: Column(
          spacing: 2.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat(
                'yyyy-MM-dd   HH:mm',
              ).format(DateTime.parse(reel.createdAt)),
              style: Styles.styleRegular16.copyWith(color: lightGreen),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return PropertyDetailsPage(id: reel.id);
                    },
                  ),
                );
              },
              child: Text(
                reel.propertyTypeName,
                style: Styles.styleBold24.copyWith(color: Colors.white),
              ),
            ),
            InkWell(
              // onTap: () {
              //   Navigator.push(context, MaterialPageRoute(builder: (context) {
              //     return guide widget.reel.cityId;
              //   },));
              // },
              child: Text(
                "${reel.cityName} , ${reel.cityState}",
                style: Styles.styleRegular16.copyWith(color: Colors.white),
              ),
            ),
            Text(
              reel.procedureType,
              style: Styles.styleRegular16.copyWith(color: Colors.white),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Area : ${reel.area} m²',
                  style: Styles.styleRegular16.copyWith(color: Colors.white),
                ),
                ViewsSection(views: '${reel.views}', color: red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
