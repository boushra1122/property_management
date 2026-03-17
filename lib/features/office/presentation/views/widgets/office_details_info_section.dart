import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_details_model.dart';

class OfficeDetailsInfoSection extends StatelessWidget {
  final OfficeDetailsModel office;
  const OfficeDetailsInfoSection({super.key, required this.office});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.h),
      child: Column(
        children: [
          ExpansionTile(
            minTileHeight: MediaQuery.of(context).size.height * 0.001,
            iconColor: lightGreen,
            tilePadding: EdgeInsets.zero,
            title: Text(
              'Number',
              style: Styles.styleRegular14.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(office.contactPhone, style: Styles.styleRegular14),
              ),
            ],
          ),
          ExpansionTile(
            iconColor: lightGreen,
            minTileHeight: MediaQuery.of(context).size.height * 0.001,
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
                child: Text(
                  '${office.city.state}, ${office.city.name}, ${office.street}',
                  style: Styles.styleRegular14,
                ),
              ),
            ],
          ),
          ExpansionTile(
            iconColor: lightGreen,
            minTileHeight: MediaQuery.of(context).size.height * 0.001,
            tilePadding: EdgeInsets.zero,
            title: Text(
              'Email',
              style: Styles.styleRegular14.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(office.email, style: Styles.styleRegular14),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
