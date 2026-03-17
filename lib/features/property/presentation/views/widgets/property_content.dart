import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/property/data/models/properties_model.dart';
import 'package:property_management/features/property/presentation/manager/property/property_cubit.dart';
import 'package:property_management/features/property/presentation/views/widgets/properties_view_body.dart';
import 'package:property_management/features/property/presentation/views/widgets/property_list_empty.dart';

class PropertyContent extends StatelessWidget {
  const PropertyContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PropertyCubit>();
    return BlocBuilder<PropertyCubit, PropertyState>(
      builder: (context, state) {
        return switch (state) {
          PropertyLoading() || PropertyInitial() => const Center(
            child: SpinKitFadingCircle(color: lightGreen),
          ),
          PropertyFailure() => Center(
            child: Text(
              'Failed to load properties.',
              style: Styles.styleSemiBold18.copyWith(color: red),
            ),
          ),
          PropertySuccess() => _buildList(context, cubit, state.properties),
          PropertyLoadingMore() => _buildList(
            context,
            cubit,
            state.currentProperties,
          ),
        };
      },
    );
  }

  Widget _buildList(
    BuildContext context,
    PropertyCubit cubit,
    List<PropertiesModel> data,
  ) {
    return RefreshIndicator(
      color: lightGreen,
      strokeWidth: 3.5,
      elevation: 10,
      backgroundColor: Colors.white,
      onRefresh: () async => cubit.refresh(),
      child: data.isEmpty
          ? const PropertyListEmpty()
          : PropertiesViewBody(
              controller: cubit.scrollController,
              properties: data,
              currentTypeId: cubit.currentTypeId ?? -1,
              latestActive: cubit.isLatest,
              oldestActive: cubit.isOldest,
              onTapLatest: cubit.toggleLatest,
              onTapOldest: cubit.toggleOldest,
              onApplyFilter: cubit.getPropertiesByFilter,
            ),
    );
  }
}
