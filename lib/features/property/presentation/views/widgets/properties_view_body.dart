import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';
import 'package:property_management/features/property/presentation/manager/property/property_cubit.dart';
import 'package:property_management/features/property/presentation/views/property_details_page.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_icons_filter_section.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_item.dart';

class PropertiesViewBody extends StatefulWidget {
  const PropertiesViewBody({
    super.key,
    required this.properties,
    required this.controller,
    required this.latestActive,
    required this.oldestActive,
    required this.onTapLatest,
    required this.onTapOldest,
    required this.onApplyFilter,
    required this.currentTypeId,
  });
  final List<PropertiesModel> properties;
  final ScrollController controller;
  final bool latestActive;
  final bool oldestActive;
  final VoidCallback onTapLatest;
  final VoidCallback onTapOldest;

  final Function(PropertyFilterOptions) onApplyFilter;
  final int currentTypeId;

  @override
  State<PropertiesViewBody> createState() => _PropertiesViewBodyState();
}

class _PropertiesViewBodyState extends State<PropertiesViewBody> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<PropertyCubit>();
    cubit.scrollController.addListener(() {
      cubit.handleScroll(cubit.scrollController);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PropertyIconsFilterSection(
          currentTypeId: widget.currentTypeId,
          onApplyFilter: widget.onApplyFilter,
          latestActive: widget.latestActive,
          oldestActive: widget.oldestActive,
          onTapLatest: widget.onTapLatest,
          onTapOldest: widget.onTapOldest,
        ),
        Expanded(
          child: Scrollbar(
            controller: widget.controller,
            trackVisibility: true,
            thickness: 10,
            radius: Radius.circular(18.h),
            interactive: true,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              controller: widget.controller,
              itemCount: widget.properties.length + 1,
              itemBuilder: (context, index) {
                if (index < widget.properties.length) {
                  final property = widget.properties[index];
                  return Material(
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
                      child: PropertyItem(property: property),
                    ),
                  );
                } else {
                  final isLoadingMore =
                      context.watch<PropertyCubit>().state
                          is PropertyLoadingMore;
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
          ),
        ),
      ],
    );
  }
}
