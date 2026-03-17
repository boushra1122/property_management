import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/presentation/views/widgets/views_section.dart';

class TransparentInfoSection extends StatelessWidget {
  const TransparentInfoSection({
    super.key,
    required this.heightfactor,
    required this.properties,
  });
  final PropertiesModel properties;

  final double heightfactor;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          heightFactor: heightfactor,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: kListColor4).withOpacity(0.92),
              border: Border.all(color: lightGreen),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        properties.propertyTypeName,
                        style: Styles.styleBold16.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: false,
                      ),
                      Text(
                        properties.officeName!,
                        style: Styles.styleRegular14.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: false,
                      ),
                      Text(
                        '${properties.cityState} : ${properties.cityName}',
                        style: Styles.styleRegular14.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: false,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${properties.price.toString()} ${properties.currency}',
                        style: Styles.styleRegular14.copyWith(
                          fontWeight: FontWeight.w700,
                          color: red,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: false,
                      ),
                      SizedBox(height: 10.h),
                      ViewsSection(views: properties.views.toString()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
