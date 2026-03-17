import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/add_property/data/model/my_property_details_model.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_images_carousel.dart';
import 'package:property_management/features/add_property/presentation/views/widgets/my_property_video_player.dart';

class MyPropertyCommonFields extends StatelessWidget {
  const MyPropertyCommonFields({super.key, required this.property});
  final MyPropertyDetailsModel property;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (property.images.isNotEmpty)
          MyPropertyImagesCarousel(images: property.images),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.h),
              if (property.video != null && property.video!.isNotEmpty)
                MyPropertyVideoPlayer(videoUrl: property.video!),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  property.propertyType.name,
                  style: Styles.styleBold16,
                ),
                subtitle: Text(
                  [
                    if (property.city.name.isNotEmpty) property.city.name,
                    if (property.city.state.isNotEmpty) property.city.state,
                  ].join(" , "),
                  style: Styles.styleRegular16,
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text("Street", style: Styles.styleBold16),
                subtitle: Text(property.street, style: Styles.styleRegular16),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text("Area", style: Styles.styleBold16),
                subtitle: Text(
                  "${property.area} m²",
                  style: Styles.styleRegular16,
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text("Procedure Type", style: Styles.styleBold16),
                subtitle: Text(
                  property.procedureType,
                  style: Styles.styleRegular16,
                ),
              ),
              if (property.ownershipType?.isNotEmpty ?? false)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text("Ownership Type", style: Styles.styleBold16),
                  subtitle: Text(
                    property.ownershipType!,
                    style: Styles.styleRegular16,
                  ),
                ),
              if (property.ownershipImage?.isNotEmpty ?? false)
                Padding(
                  padding: EdgeInsets.all(16.h),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: darkGreen, width: 1),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: NetworkImageWidget(
                        imageurl: property.ownershipImage!,
                      ),
                    ),
                  ),
                ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text("Description", style: Styles.styleBold16),
                subtitle: Text(
                  property.description ?? '',
                  style: Styles.styleRegular16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
