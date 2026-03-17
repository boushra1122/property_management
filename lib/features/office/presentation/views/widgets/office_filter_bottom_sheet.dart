import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/office/data/model/office_filter_options.dart';
import 'package:property_management/features/office/presentation/manager/office_filter/office_filter_cubit.dart';
import 'package:property_management/features/location/presentation/views/widgets/city_selector_controller.dart';
import 'package:property_management/core/widgets/filter_button_section.dart';
import 'package:property_management/features/office/presentation/views/widgets/rate_range_slider.dart';
import 'package:property_management/features/office/presentation/views/widgets/office_sorting_section.dart';
import 'package:property_management/features/location/presentation/views/widgets/state_filter_controller.dart';

class OfficeFilterBottomSheet extends StatelessWidget {
  final Function(OfficeFilterOptions) onApply;

  const OfficeFilterBottomSheet({super.key, required this.onApply});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OfficeFilterCubit(),
      child: _FilterBottomSheetContent(onApply: onApply),
    );
  }
}

class _FilterBottomSheetContent extends StatelessWidget {
  final Function(OfficeFilterOptions) onApply;

  const _FilterBottomSheetContent({required this.onApply});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.h),
      child: SingleChildScrollView(
        child: BlocBuilder<OfficeFilterCubit, OfficeFilterState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                StateFilterController(
                  onStateSelected: (id) =>
                      context.read<OfficeFilterCubit>().setStateId(id),
                ),
                SizedBox(height: 25.h),
                CitySelectorController(
                  onCitySelected: (id) =>
                      context.read<OfficeFilterCubit>().setCityId(id),
                ),
                SizedBox(height: 30.h),
                RateRangeSlider(
                  minValue: state.minRate,
                  maxValue: state.maxRate,
                  onChanged: (min, max) =>
                      context.read<OfficeFilterCubit>().setRateRange(min, max),
                ),
                SizedBox(height: 25.h),
                OfficeSortingSection(
                  onSortColumnChanged: (column) =>
                      context.read<OfficeFilterCubit>().setSortColumn(column),
                  onSortDirectionChanged: (direction) =>
                      context.read<OfficeFilterCubit>().setSortDirection(direction),
                ),
                SizedBox(height: 25.h),
                FilterButtonSection(
                  onPressed: () {
                    final current = context.read<OfficeFilterCubit>().state;
                    final filters = OfficeFilterOptions(
                      stateId: current.stateId,
                      cityId: current.cityId,
                      minRate: current.minRate,
                      maxRate: current.maxRate,
                      column: current.sortColumn,
                      direction: current.sortDirection,
                    );
                    Navigator.of(context).pop();
                    onApply(filters);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
