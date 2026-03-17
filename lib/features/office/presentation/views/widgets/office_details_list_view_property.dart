import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/presentation/manager/office_details/office_details_cubit.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_details_property_item.dart';
import 'package:property_management/features/property/presentation/views/property_details_page.dart';

class OfficeDetailsListViewProperty extends StatefulWidget {
  const OfficeDetailsListViewProperty({super.key, required this.id});
  final int id;
  @override
  State<OfficeDetailsListViewProperty> createState() =>
      _OfficeDetailsListViewPropertyState();
}

class _OfficeDetailsListViewPropertyState
    extends State<OfficeDetailsListViewProperty> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OfficeDetailsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.getPropertiesByOffice(officeId: widget.id);
    });
    scrollController.addListener(() {
      cubit.handleScroll(scrollController);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OfficeDetailsCubit, OfficeDetailsState>(
      builder: (context, state) {
        if (state is PropertyByOfficeLoading) {
          return Center(child: SpinKitFadingCircle(color: lightGreen));
        } else if (state is PropertyByOfficeFailure) {
          return Center(
            child: Text(
              'Failed to load properties.',
              style: Styles.styleSemiBold18.copyWith(color: red),
            ),
          );
        } else if (state is PropertyByOfficeSuccess) {
          final properties = state.property;
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            controller: scrollController,
            itemCount: properties.length + 1,
            itemBuilder: (context, index) {
              if (index < properties.length) {
                final property = properties[index];
                return Padding(
                  padding: EdgeInsets.only(
                    left: 20.h,
                    right: 20.h,
                    bottom: 30.h,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return PropertyDetailsPage(id: property.id);
                            },
                          ),
                        );
                      },
                      child: OfficeDetailsPropertyItem(property: property),
                    ),
                  ),
                );
              } else {
                return state is PropertyByOfficeLoadingMore
                    ? Padding(
                        padding: EdgeInsets.all(20.h),
                        child: Center(
                          child: SpinKitFadingCircle(color: lightGreen),
                        ),
                      )
                    : const SizedBox();
              }
            },
          );
        }
        return SizedBox();
      },
    );
  }
}
