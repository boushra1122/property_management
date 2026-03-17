import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/property_details_model.dart';
import 'package:property_management/features/property/presentation/manager/property_details/property_details_cubit.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_details_image_slider.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_info_column.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_attribute_row.dart';
import 'package:property_management/features/property/presentation/views/widgets/similar_property_section.dart';
import 'package:property_management/features/property/presentation/views/widgets/type_property_section.dart';

class PropertyDetailsBody extends StatefulWidget {
  const PropertyDetailsBody({
    super.key,
    required this.propertyDetails,
    required this.id,
  });

  final PropertyDetailsModel propertyDetails;
  final int id;
  @override
  State<PropertyDetailsBody> createState() => _PropertyDetailsBodyState();
}

class _PropertyDetailsBodyState extends State<PropertyDetailsBody> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<PropertyDetailsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.getPropertiesSimilar(propertyOfficeId: widget.id);
    });
    scrollController.addListener(() {
      cubit.handleScroll(scrollController);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h, left: 20.h),
            child: Text(
              DateFormat(
                'yyyy-MM-dd   HH:mm',
              ).format(DateTime.parse(widget.propertyDetails.createdAt)),
              style: Styles.styleRegular14.copyWith(color: lightGreen),
            ),
          ),
          PropertyDetailsImageSlider(images: widget.propertyDetails.images),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h),
            child: widget.propertyDetails.procedureType == 'Sale'
                ? TypePropertySection(
                    title:
                        '  ${widget.propertyDetails.procedureType}   Ownership Type : ${widget.propertyDetails.ownershipType}  ',
                  )
                : TypePropertySection(
                    title: '  ${widget.propertyDetails.procedureType}  ',
                  ),
          ),
          Column(
            children: [
              PropertyInfoColumn(property: widget.propertyDetails),
              SizedBox(height: 25.h),
              PropertyAttributeRow(
                attributes: widget.propertyDetails.propertyAttributes,
              ),
              SizedBox(height: 40.h),
              BlocBuilder<PropertyDetailsCubit, PropertyDetailsState>(
                builder: (context, state) {
                  if (state is PropertySimilarLoading) {
                    return Center(
                      child: SpinKitFadingCircle(color: lightGreen),
                    );
                  } else if (state is PropertySimilarFailure) {
                    return Center(
                      child: Text(
                        'Failed to load similar properties.',
                        style: Styles.styleSemiBold18.copyWith(color: red),
                      ),
                    );
                  } else if (state is PropertySimilarSuccess) {
                    final properties = state.property;
                    final isLoadingMore = state is PropertySimilarLoadingMore;
                    if (properties.isEmpty) {
                      return SizedBox();
                    } else {
                      return SimilarPropertySection(
                        isLoadingMore: isLoadingMore,
                        properties: properties,
                        scrollController: scrollController,
                      );
                    }
                  }
                  return SizedBox();
                },
              ),
              SizedBox(height: 35.h),
            ],
          ),
        ],
      ),
    );
  }
}
