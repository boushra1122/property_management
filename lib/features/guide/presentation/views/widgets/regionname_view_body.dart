// features/guide/presentation/views/widgets/regionname_view_body.dart
import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/guide/data/model/citymodel.dart';

class RegionnameViewBody extends StatelessWidget {
  final Cities place;
  const RegionnameViewBody({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          place.name! ,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Styles.styleBold17.copyWith(color: darkGreen)
        ),
        SizedBox(height: 6),
        Text(
          place.description ?? "",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Styles.styleRegular14,
        ),
      ],
    );
  }
}
