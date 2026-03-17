import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/property_image_slider.dart';
import 'package:property_management/core/widgets/top_left_circle_clipper.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_model.dart';

class CustomListViewMyPropertiesItem extends StatelessWidget {
  final MyPropertyModel property;

  const CustomListViewMyPropertiesItem({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 27.h,
          left: 37.h,
          child: CircleAvatar(
            backgroundColor: lightGreen.withOpacity(0.5),
            radius: 28.h,
            child: Icon(FontAwesomeIcons.user, size: 30.h, color: darkGreen),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.h, vertical: 30.h),
          child: ClipPath(
            clipper: TopLeftInnerCircleClipper(),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: darkGreen, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12),
                    ),
                    child: PropertyImageSlider(
                      imagesPath: property.images,
                      onImageChanged: (index) {},
                      autoPlay: false,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                property.propertyTypeName,
                                style: Styles.styleBold17,
                              ),
                              Text(
                                property.cityName,
                                style: Styles.styleRegular14,
                              ),
                              Text(
                                property.state,
                                style: Styles.styleRegular14,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.h),
                        Column(
                          children: [
                            Text(
                              property.procedureType,
                              style: Styles.styleRegular14,
                            ),
                            Text(
                              DateFormat(
                                'yyyy-MM-dd   HH:mm',
                              ).format(DateTime.parse(property.createdAt)),
                              style: Styles.styleRegular14.copyWith(
                                color: lightGreen,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
