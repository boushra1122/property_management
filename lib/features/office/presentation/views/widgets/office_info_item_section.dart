import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/presentation/views/widgets/star_rating.dart';

class OfficeInfoItemSection extends StatelessWidget {
  final OfficeModel office;

  const OfficeInfoItemSection({super.key, required this.office});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(office.name, style: Styles.styleBold16),
          FittedBox(
            child: Text(
              '${office.city.state} - ${office.city.name}',
              style: Styles.styleRegular14,
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StarRating(rating: office.rate),
              FittedBox(
                child: Text(
                  'followers : ${office.followersCount}',
                  style: Styles.styleRegular14.copyWith(color: red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
