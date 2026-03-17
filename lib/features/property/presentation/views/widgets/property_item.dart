import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/property/presentation/views/widgets/transparent_info_section.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/presentation/views/widgets/dots_indicator_section.dart';
import 'package:property_management/core/widgets/property_image_slider.dart';
import 'package:property_management/features/property/presentation/views/widgets/type_property_section.dart';

class PropertyItem extends StatefulWidget {
  const PropertyItem({super.key, required this.property});
  final PropertiesModel property;

  @override
  State<PropertyItem> createState() => _PropertyItemState();
}

class _PropertyItemState extends State<PropertyItem> {
  int _currentImageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 25.h, right: 25.h, bottom: 35.h, top: 8.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: shadowColor!,
              offset: const Offset(8, 6),
              blurRadius: 5,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PropertyImageSlider(
                    height: MediaQuery.sizeOf(context).height * 0.32,
                    autoPlay: false,
                    imagesPath: widget.property.images,
                    onImageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                  ),
                  DotsIndicatorSection(
                    widget: widget,
                    currentImageIndex: _currentImageIndex,
                  ),
                  TransparentInfoSection(
                    properties: widget.property,
                    heightfactor: 0.27.h,
                  ),
                  Positioned(
                    top: 4.h,
                    left: 10.h,
                    child: TypePropertySection(
                      title: widget.property.procedureType,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
