import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/widgets/filter_button_section.dart';
import 'package:property_management/core/widgets/select_dropdown.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/location/presentation/views/widgets/city_selector_controller.dart';
import 'package:property_management/features/location/presentation/views/widgets/state_filter_controller.dart';
import 'package:property_management/features/property/data/models/property_filter_options.dart';
import 'package:property_management/features/property/presentation/manager/property_filter/property_filter_cubit.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_sorting_section.dart';
import 'package:property_management/features/property/presentation/views/widgets/row_in_filter_section.dart';

class PropertyFilterBottomSheet extends StatelessWidget {
  const PropertyFilterBottomSheet({
    super.key,
    required this.onApplyFilter,
    this.currentTypeId,
  });

  final Function(PropertyFilterOptions) onApplyFilter;
  final int? currentTypeId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PropertyFilterCubit(),
      child: BlocBuilder<PropertyFilterCubit, PropertyFilterState>(
        builder: (context, state) {
          final cubit = context.read<PropertyFilterCubit>();
          return SingleChildScrollView(
            padding: EdgeInsets.all(20.h),
            child: Column(
              spacing: 25.h,
              children: [
                StateFilterController(onStateSelected: cubit.setStateId),
                CitySelectorController(onCitySelected: cubit.setCityId),
                RowInFilterSection(
                  title: 'price',
                  minInitial: state.priceMin,
                  maxInitial: state.priceMax,
                  onMinChanged: cubit.setPriceMin,
                  onMaxChanged: cubit.setPriceMax,
                ),
                SelectDropdown(
                  title: 'Currency :',
                  items: kListCurrency,
                  onChanged: cubit.setCurrency,
                ),
                RowInFilterSection(
                  title: 'area',
                  minInitial: state.areaMin,
                  maxInitial: state.areaMax,
                  onMinChanged: cubit.setAreaMin,
                  onMaxChanged: cubit.setAreaMax,
                ),
                SelectDropdown(
                  title: 'Procedure Type :',
                  items: kListProcedureType,
                  onChanged: cubit.setProcedureType,
                ),
                if (state.procedureType == 'Sale')
                  SelectDropdown(
                    title: 'Ownership Type :',
                    items: kListOwnershipType,
                    onChanged: cubit.setOwnershipType,
                  ),
                PropertySortingSection(
                  onSortColumnChanged: cubit.setSortColumn,
                  onSortDirectionChanged: cubit.setSortDirection,
                ),
                FilterButtonSection(
                  onPressed: () {
                    final filter = state.toOptions(currentTypeId);
                    onApplyFilter(filter);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
