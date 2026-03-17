// features/guide/presentation/views/widgets/searchitem_view_body.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/guide/data/model/citymodel.dart';
import 'package:property_management/features/guide/presentation/views/guidedetails_view.dart';
import 'package:property_management/features/guide/presentation/views/widgets/regionname_view_body.dart';

class SearchitemViewBody extends StatelessWidget {
  final List<Cities> filteredPlaces;
  const SearchitemViewBody({super.key, required this.filteredPlaces});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: filteredPlaces.length,
        itemBuilder: (context, index) {
          final place = filteredPlaces[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GuidedetailsView(
                    placeTitle: place.name ?? '',
                    description: place.description ?? '',
                  ),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 20.h),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.h),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: kListColor4),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(50),
                      ),
                    ),
                    margin: EdgeInsets.only(left: 10.h, right: 10.h),
                    child: RegionnameViewBody(place: place),
                  ),
                  Positioned(
                    top: -15.h,
                    left: 0,
                    child: Icon(
                      FontAwesomeIcons.locationDot,
                      color: red,
                      size: 40,
                    ),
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
