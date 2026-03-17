import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/presentation/views/widgets/list_view_similar_property.dart';

class SimilarPropertySection extends StatelessWidget {
  const SimilarPropertySection({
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
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.35,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: shadowColor!,
            offset: const Offset(0, 4),
            blurRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 20.h,top: 8.h,bottom: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Similar Property', style: Styles.styleBold20),
            Expanded(
              child: ListViewSimilarProperty(
                isLoadingMore: isLoadingMore,
                scrollController: scrollController,
                properties: properties,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
