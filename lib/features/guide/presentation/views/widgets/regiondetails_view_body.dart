// features/guide/presentation/views/widgets/regiondetails_view_body.dart
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';

// ignore: must_be_immutable
class RegiondetailsViewBody extends StatelessWidget {
  final String placeTitle;
  final String description;

  late ScrollController scrollController;
  RegiondetailsViewBody({
    super.key,
    required this.scrollController,
    required this.placeTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: scrollController,
      padding: EdgeInsets.all(12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            placeTitle,
            style: Styles.styleBold24.copyWith(color: darkGreen),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 16.h),
          Text(
            description,
            style: Styles.styleSemiBold18,
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}
