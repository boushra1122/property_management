import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/network_image_widget.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/presentation/views/property_details_page.dart';
import 'package:property_management/features/property/presentation/views/widgets/transparent_info_section.dart';

class ListViewSimilarProperty extends StatelessWidget {
  const ListViewSimilarProperty({
    super.key,
    required this.properties,
    required this.scrollController,
    required this.isLoadingMore,
  });
  final List<PropertiesModel> properties;
  final ScrollController scrollController;
  final bool isLoadingMore;
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: scrollController,
      trackVisibility: true,
      thickness: 5,
      radius: Radius.circular(18.h),
      interactive: true,
      child: ListView.builder(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: properties.length + 1,
        itemBuilder: (context, index) {
          if (index < properties.length) {
            final property = properties[index];
            return Padding(
              padding: EdgeInsets.only(top: 8.h, right: 16.h),
              child: InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return PropertyDetailsPage(id: property.id);
                      },
                    ),
                  );
                },
                child: Stack(
                  children: [
                    Container(
                      width: MediaQuery.sizeOf(context).height * 0.32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: shadowColor!,
                            offset: const Offset(4, 8),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20),
                        ),
                        child: NetworkImageWidget(
                          imageurl: property.images.first,
                        ),
                      ),
                    ),
                    TransparentInfoSection(
                      properties: property,
                      heightfactor: 0.35,
                    ),
                  ],
                ),
              ),
            );
          } else {
            return isLoadingMore
                ? Padding(
                    padding: EdgeInsets.all(16.h),
                    child: Center(
                      child: SpinKitFadingCircle(color: lightGreen),
                    ),
                  )
                : const SizedBox();
          }
        },
      ),
    );
  }
}
